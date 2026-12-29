import { afterEach, beforeEach, describe, expect, it, spyOn } from 'bun:test';
import { fireEvent, render, screen } from '@testing-library/react';
import * as actions from '../events/act';
import {
  gameDataAtom,
  gameStaticDataAtom,
  resetStore,
  store,
} from '../events/store';
import { RimWeaponParts } from './RimWeaponParts';

const current = {
  installed: {
    grip: 'brown',
    barrel: 'tube',
    bolt: 'slide',
    feed: 'flush',
    rail: 'quiet',
  },
  sources: { grey: 'replacement' },
  magazine: { name: '9mm', capacity: 12, icon: 'magazine.png' },
  colors: {},
  sourceColors: {},
  revision: 'initial',
};

function expectDisabled(label: string) {
  const button = screen.getByText(label).closest('[aria-disabled]');
  expect(button?.getAttribute('aria-disabled')).toBe('true');
}

describe('RimWeaponParts', () => {
  beforeEach(() => {
    const profile = {
      grip: ['brown', 'grey'],
      barrel: ['tube'],
      bolt: ['slide'],
      feed: ['flush'],
      rail: ['quiet', 'lamp'],
    };
    const icons = Object.fromEntries(
      Object.values(profile)
        .flat()
        .map((id) => [id, `${id}.png`]),
    );
    store.set(gameStaticDataAtom, {
      family: 'pm',
      model: 'pistol',
      weapon: 'Makarov',
      required: ['barrel', 'bolt', 'feed'],
      profile,
      icons,
      sprites: { ...icons, base: 'pistol.png' },
      labels: { ...icons, grey: 'Резиновые накладки' },
    });
    store.set(gameDataAtom, current);
  });

  afterEach(resetStore);

  it('shows the real magazine, previews its colour and only sends paint', () => {
    const send = spyOn(actions, 'sendAct');
    try {
      const spray = { color: '#20aaff', source: 'held-can' };
      const matrices = { [spray.color]: [1, 2, 3, 4, 5, 6, 7, 8, 9] };
      store.set(gameDataAtom, { ...current, spray, matrices });
      const { container } = render(<RimWeaponParts />);
      fireEvent.click(screen.getByText('Магазин *'));
      expect(screen.getByText('9mm')).toBeTruthy();
      expect(screen.queryByText('Снять деталь')).toBeNull();
      expect(screen.queryByText('Заменить')).toBeNull();
      fireEvent.click(screen.getByText('Примерить цвет'));
      const sprite = () =>
        container.querySelector<HTMLImageElement>(
          '.RimParts__sprite img[src="flush.png"]',
        );
      expect(sprite()?.style.filter).toContain('20aaff');
      expect(
        container.querySelector('feColorMatrix')?.getAttribute('values'),
      ).toBe('1 4 7 0 0 2 5 8 0 0 3 6 9 0 0 0 0 0 1 0');
      fireEvent.click(screen.getByText('Сейчас'));
      expect(sprite()?.style.filter || '').toBe('');
      expect(send).not.toHaveBeenCalled();
      fireEvent.click(screen.getByText('Примерка'));
      fireEvent.click(screen.getByText('Покрасить'));
      expect(send).toHaveBeenCalledWith('paint', {
        socket: 'feed',
        revision: 'initial',
        ...spray,
      });
    } finally {
      send.mockRestore();
    }
  });

  it('disables paint on missing parts and after the held can changes', () => {
    const spray = { color: '#008844', source: 'can' };
    store.set(gameDataAtom, {
      ...current,
      spray,
      magazine: null,
      installed: { ...current.installed, feed: '' },
    });
    const { rerender } = render(<RimWeaponParts />);
    fireEvent.click(screen.getByText('Магазин *'));
    expect(screen.getByText('Магазин снят')).toBeTruthy();
    expectDisabled('Примерить цвет');
    fireEvent.click(screen.getByText('Корпус'));
    fireEvent.click(screen.getByText('Примерить цвет'));
    store.set(gameDataAtom, {
      ...current,
      spray: { ...spray, source: 'another' },
    });
    rerender(<RimWeaponParts />);
    expectDisabled('Покрасить');
  });

  it('previews a replacement before sending the exact item and revision', () => {
    const send = spyOn(actions, 'sendAct');
    try {
      const { container } = render(<RimWeaponParts />);
      const layer = (id: string) =>
        container.querySelector(`.RimParts__sprite img[src="${id}.png"]`);
      fireEvent.click(screen.getByText('Резиновые накладки'));
      expect(layer('grey')).not.toBeNull();
      expect(layer('brown')).toBeNull();
      fireEvent.click(screen.getByText('Сейчас'));
      expect(layer('brown')).not.toBeNull();
      expect(send).not.toHaveBeenCalled();
      fireEvent.click(screen.getByText('Примерка'));
      fireEvent.click(screen.getByText('Заменить'));
      expect(send).toHaveBeenCalledWith('change', {
        socket: 'grip',
        finish: 'grey',
        revision: 'initial',
        source: 'replacement',
      });
    } finally {
      send.mockRestore();
    }
  });

  it('blocks a stale item selection and cancels preview on a new revision', () => {
    const { rerender } = render(<RimWeaponParts />);
    fireEvent.click(screen.getByText('Резиновые накладки'));
    store.set(gameDataAtom, { ...current, sources: { grey: 'another item' } });
    rerender(<RimWeaponParts />);
    expectDisabled('Заменить');
    store.set(gameDataAtom, { ...current, revision: 'new build' });
    rerender(<RimWeaponParts />);
    expect(screen.queryByText('Заменить')).toBeNull();
  });

  it('keeps a frame-mounted pistol light when previewing barrel removal', () => {
    store.set(gameDataAtom, {
      ...current,
      installed: { ...current.installed, rail: 'lamp' },
    });
    const { container } = render(<RimWeaponParts />);
    fireEvent.click(screen.getByText('Ствол *'));
    fireEvent.click(screen.getByText('Снять деталь'));
    expect(
      container.querySelector('.RimParts__sprite img[src="tube.png"]'),
    ).toBeNull();
    expect(
      container.querySelector('.RimParts__sprite img[src="lamp.png"]'),
    ).not.toBeNull();
  });

  it('removes the suppressor from the barrel preview and warns before confirmation', () => {
    const { container } = render(<RimWeaponParts />);
    fireEvent.click(screen.getByText('Ствол *'));
    fireEvent.click(screen.getByText('Снять деталь'));
    expect(screen.getByRole('status').textContent).toContain(
      'Огонь заблокирован',
    );
    expect(
      container.querySelector('.RimParts__sprite img[src="quiet.png"]'),
    ).toBeNull();
    fireEvent.click(screen.getByText('Отменить'));
    expect(
      container.querySelector('.RimParts__sprite img[src="quiet.png"]'),
    ).not.toBeNull();
  });
});
