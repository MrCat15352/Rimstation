import { afterEach, beforeEach, describe, expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';
import * as actions from '../../events/act';
import { gameStaticDataAtom, resetStore, store } from '../../events/store';
import { Orbit } from '.';

const range = {
  full_name: 'CentCom — Полигон',
  map_area: 'CentCom Poligon',
  ref: 'range',
};
const points = {
  alive: [{ full_name: 'Crew member', ref: 'other' }],
  antagonists: [],
  critical: [],
  deadchat_controlled: [],
  dead: [],
  ghosts: [],
  maps: [range],
  misc: [],
  npcs: [],
};

describe('Orbit map destinations', () => {
  beforeEach(() => {
    store.set(gameStaticDataAtom, points);
  });
  afterEach(resetStore);

  it('opens Maps and follows a clicked landmark using the existing orbit action', () => {
    const send = spyOn(actions, 'sendAct');
    try {
      render(<Orbit />);
      expect(screen.getByText('Maps - (1)')).toBeDefined();
      fireEvent.click(screen.getByText(range.full_name));
      expect(send).toHaveBeenCalledWith('orbit', {
        ref: range.ref,
        auto_observe: false,
      });
    } finally {
      send.mockRestore();
    }
  });

  it('matches either the marker or area name even on immediate Enter', () => {
    const send = spyOn(actions, 'sendAct');
    try {
      render(<Orbit />);
      const input = screen.getByPlaceholderText('Search...');
      for (const value of ['полигон', 'poligon']) {
        fireEvent.change(input, { target: { value } });
        fireEvent.keyDown(input, { key: 'Enter' });
        expect(send).toHaveBeenLastCalledWith('orbit', {
          ref: range.ref,
          auto_observe: false,
        });
      }
      expect(send).toHaveBeenCalledTimes(2);
    } finally {
      send.mockRestore();
    }
  });

  it('hides the category on maps without destinations', () => {
    store.set(gameStaticDataAtom, { ...points, maps: [] });
    render(<Orbit />);
    expect(screen.queryByText(/^Maps -/)).toBeNull();
  });
});
