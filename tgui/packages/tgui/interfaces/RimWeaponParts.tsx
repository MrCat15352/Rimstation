import { useState } from 'react';
import { Box, Button, ColorBox, Section, Stack } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';

import { useBackend } from '../backend';
import { Window } from '../layouts';

type TextMap = Record<string, string>;
type Family = 'skm' | 'pm' | 'e80';
type Data = {
  family: Family;
  model: string;
  weapon: string;
  profile: Record<string, string[]>;
  labels: TextMap;
  sprites: TextMap;
  icons: TextMap;
  required: string[];
  installed: Record<string, string | null>;
  occupied: TextMap;
  sources: TextMap;
  colors: TextMap;
  matrices: Record<string, number[]>;
  sourceColors: TextMap;
  magazine: { name: string; capacity: number; icon: string } | null;
  spray: {
    color: string;
    source: string;
    empty: BooleanLike;
    capped: BooleanLike;
    removing: BooleanLike;
  } | null;
  revision: string;
  restore: BooleanLike;
  unavailable: BooleanLike;
  folded: BooleanLike;
  deployed: BooleanLike;
};

const labels: TextMap = {
  base: 'Корпус',
  stock: 'Приклад',
  grip: 'Рукоять',
  barrel: 'Ствол',
  bolt: 'Затвор',
  feed: 'Магазин',
  optic: 'Прицел',
  rail: 'Обвес',
  head: 'Излучатель',
  control: 'Контроллер',
};

type Pin = [string, number, number];
// Coordinates use the 48 x 32 world sprite, with its top-left corner as origin.
const pins: Record<Family, Pin[]> = {
  skm: [
    ['stock', 6, 14],
    ['optic', 19, 10],
    ['feed', 26, 22],
    ['rail', 37, 17],
  ],
  pm: [
    ['grip', 16, 18],
    ['rail', 34, 11],
    ['feed', 16, 25],
    ['barrel', 29, 13],
  ],
  e80: [
    ['optic', 18, 10],
    ['head', 39, 14],
    ['stock', 6, 16],
    ['feed', 25, 22],
  ],
};

type Choice = {
  finish: string;
  revision: string;
  source: string;
  color?: string;
};

function requiresBarrel(finish: string | null) {
  return finish === 'quiet' || finish === 'light';
}

function getPaintHint(current: string, spray: Data['spray'], color?: string) {
  if (!current) return 'Сначала установите деталь';
  if (!spray) return 'Возьмите баллончик в руку';
  if (spray.capped) return 'Alt + ЛКМ по баллончику для снятия крышки';
  if (spray.empty) return 'Баллончик пуст';
  if (spray.removing) return 'Отключите режим смывки';
  if (spray.color === color) return 'Этот цвет уже нанесён';
  return '';
}

function Sprite({ src, color }: { src: string; color?: string }) {
  const id = color && `rim-${color.slice(1)}`;
  return (
    <img
      alt=""
      src={src}
      draggable={false}
      style={id ? { filter: `url(#${id})` } : undefined}
    />
  );
}

// SVG orders the coefficients by output channel, BYOND by input channel.
function PaintFilters({ matrices }: Pick<Data, 'matrices'>) {
  return (
    <svg
      width="0"
      height="0"
      aria-hidden="true"
      style={{ position: 'absolute' }}
    >
      <defs>
        {Object.entries(matrices).map(([hex, matrix]) => {
          const rows = [0, 1, 2].map(
            (i) => `${matrix[i]} ${matrix[i + 3]} ${matrix[i + 6]} 0 0`,
          );
          return (
            <filter
              key={hex}
              id={`rim-${hex.slice(1)}`}
              colorInterpolationFilters="sRGB"
            >
              <feColorMatrix values={`${rows.join(' ')} 0 0 0 1 0`} />
            </filter>
          );
        })}
      </defs>
    </svg>
  );
}

export function RimWeaponParts() {
  const { act, data } = useBackend<Data>();
  const {
    family,
    model,
    weapon,
    profile,
    required,
    sprites,
    icons,
    installed,
    occupied,
    sources,
    colors = {},
    sourceColors = {},
    spray,
    magazine,
    revision,
    restore,
    unavailable,
    folded,
    deployed,
  } = data;
  const [slot, setSlot] = useState(
    { skm: 'stock', pm: 'grip', e80: 'head' }[family],
  );
  const [choice, setChoice] = useState<Choice | null>(null);
  const [before, setBefore] = useState(false);
  const names: TextMap = {
    ...labels,
    feed: family === 'e80' ? 'Ячейка' : 'Магазин',
    grip: family === 'pm' ? 'Накладки' : 'Рукоять',
  };
  const wanted = choice?.revision === revision ? choice : null;
  const isFrame = slot === 'base';
  const isMagazine = slot === 'feed' && family !== 'e80';
  const fixed = isFrame || isMagazine;
  const current = isFrame ? 'base' : installed[slot] || '';
  const painting = !!wanted?.color;
  const changing = !!wanted && (painting || wanted.finish !== current);
  const selected = wanted?.finish ?? current;
  const preview = changing && !before;
  const shown = { ...installed };
  const tints = { ...colors };
  if (preview && wanted?.color) {
    tints[slot] = wanted.color;
  } else if (preview) {
    shown[slot] = selected;
    if (slot !== 'feed' || !current) tints[slot] = sourceColors[selected];
    if (slot === 'barrel' && !selected && requiresBarrel(shown.rail)) {
      shown.rail = null;
    }
  }
  const sockets = Object.keys(profile);
  const removable = sockets.some(
    (id) => installed[id] && (id !== 'feed' || family === 'e80'),
  );
  const missing = required.filter((id) => !shown[id]);
  const status = (id: string) => {
    if (id === current) return 'На оружии';
    if (slot === 'feed' && current) return 'Сменить оформление';
    if (sources[id]) return 'Доступно';
    return 'Нет в инвентаре';
  };
  const paintHint = getPaintHint(current, spray, colors[slot]);
  const blocked = painting
    ? !!paintHint ||
      spray?.source !== wanted?.source ||
      spray?.color !== wanted?.color
    : !!selected &&
      !(slot === 'feed' && current) &&
      (!sources[selected] || sources[selected] !== wanted?.source);
  const needsBarrel = requiresBarrel(selected) && !installed.barrel;
  const canSave = changing && !before && !blocked && !needsBarrel;
  const clear = () => {
    setChoice(null);
    setBefore(false);
  };
  function commit() {
    if (!canSave) return;
    if (painting) {
      act('paint', {
        socket: slot,
        revision,
        source: wanted?.source,
        color: wanted?.color,
      });
    } else {
      act('change', {
        socket: slot,
        finish: selected,
        revision,
        source: wanted?.source,
      });
    }
    clear();
  }
  function selectSlot(id: string) {
    clear();
    setSlot(id);
  }
  function describeSocket(id: string) {
    if (id === 'base') return tints.base ? 'Окрашен' : 'Штатный';
    if (id === 'feed' && magazine) return magazine.name;
    const item = shown[id];
    if (item) return data.labels[item];
    return occupied?.[id] || (missing.includes(id) ? 'Нет детали' : 'Свободно');
  }
  const renderSocket = (id: string) => {
    const lost = missing.includes(id);
    const isMag = id === 'feed' && !!magazine;
    return (
      <Button
        key={id}
        selected={slot === id}
        aria-pressed={slot === id}
        color={lost ? 'bad' : undefined}
        textAlign="center"
        tooltip={describeSocket(id)}
        onClick={() => selectSlot(id)}
      >
        <span>
          {names[id]}
          {required.includes(id) ? ' *' : ''}
        </span>
        {isMag && ` · ${magazine.capacity}`}
        {lost && ' (!)'}
      </Button>
    );
  };
  const shortBody = ['skm_carbine', 'skm_inteqsmg'].includes(model);
  const layer = (id: string, socket = id) => (
    <Sprite key={id} src={sprites[id]} color={tints[socket]} />
  );
  function statusMessage() {
    if (occupied?.[slot]) {
      return 'Крепление занято. Снимите обвес через действие оружия.';
    }
    if (needsBarrel) return 'Сначала установите ствол.';
    if (painting) {
      return blocked
        ? 'Баллончик изменился. Выберите цвет заново.'
        : 'Покраска выбранной детали из баллончика в руке.';
    }
    if (changing && blocked) {
      return 'Для установки нужна деталь в руке, коробке или рюкзаке.';
    }
    if (missing.length) {
      const parts = missing.map((id) => names[id].toLowerCase()).join(', ');
      return `Огонь заблокирован. Не хватает деталей — ${parts}.`;
    }
    if (unavailable) return 'Для сборки верните снятые детали в инвентарь.';
    return '* Обязательная деталь';
  }
  const socketIds = ['base', ...sockets];
  const split = Math.ceil(socketIds.length / 2);
  return (
    <Window width={790} height={424} title="Модификация оружия">
      <Window.Content overflow="auto">
        <PaintFilters matrices={data.matrices || {}} />
        <div className="RimParts">
          <Section
            fill
            title={weapon}
            buttons={
              <>
                <Button selected={!preview} onClick={() => setBefore(true)}>
                  Сейчас
                </Button>
                <Button
                  selected={preview}
                  disabled={!changing}
                  onClick={() => setBefore(false)}
                >
                  Примерка
                </Button>
              </>
            }
          >
            <Stack fill vertical>
              <Stack.Item grow className="RimParts__sprite">
                {layer('base')}
                {sockets.map((id) => {
                  const part = shown[id];
                  if (!part) return null;
                  return layer(
                    id === 'stock' && folded ? `${part}_folded` : part,
                    id,
                  );
                })}
                {model === 'skm_lmg' &&
                  shown.barrel &&
                  layer(deployed ? 'open' : 'shut', 'barrel')}
                {family === 'skm' &&
                  !shown.bolt &&
                  shown.optic &&
                  layer('support')}
                <svg viewBox="0 0 480 320" aria-hidden="true">
                  {pins[family].map(([id, x, y]) => (
                    <circle
                      key={id}
                      cx={(shortBody && x > 10 ? x - 5 : x) * 10}
                      cy={(shortBody && y < 20 ? y - 2 : y) * 10}
                      r={8}
                      className={slot === id ? 'active' : undefined}
                      onClick={() => selectSlot(id)}
                    >
                      <title>{names[id]}</title>
                    </circle>
                  ))}
                </svg>
              </Stack.Item>
              <Stack className="RimParts__sockets">
                {socketIds.slice(0, split).map(renderSocket)}
              </Stack>
              <Stack className="RimParts__sockets">
                {socketIds.slice(split).map(renderSocket)}
              </Stack>
            </Stack>
          </Section>
          <Stack vertical>
            <Stack.Item grow>
              <Section fill title={names[slot]} scrollable>
                {fixed ? (
                  <>
                    <Stack align="center">
                      {(isFrame || magazine) && (
                        <div className="RimParts__picture">
                          <Sprite
                            src={
                              magazine && isMagazine
                                ? magazine.icon
                                : sprites.base
                            }
                            color={tints[slot]}
                          />
                        </div>
                      )}
                      <Stack.Item grow>
                        <Box bold>
                          {isFrame ? weapon : magazine?.name || 'Магазин снят'}
                        </Box>
                        <Box color="label" mt={0.5}>
                          {isFrame
                            ? 'Несъёмная часть'
                            : magazine
                              ? `${current === 'drum' ? 'Барабан' : 'Магазин'} · ${magazine.capacity}`
                              : 'Пусто'}
                        </Box>
                      </Stack.Item>
                    </Stack>
                    {isMagazine && (
                      <Box mt={1}>Магазин меняется обычной перезарядкой.</Box>
                    )}
                  </>
                ) : (
                  <Stack vertical>
                    {profile[slot].map((id) => (
                      <Button
                        key={id}
                        fluid
                        selected={selected === id}
                        aria-pressed={selected === id}
                        py={0.5}
                        lineHeight={1.4}
                        onClick={() => {
                          setBefore(false);
                          setChoice({
                            finish: id,
                            revision,
                            source: sources[id] || '',
                          });
                        }}
                      >
                        <Stack align="center">
                          <div className="RimParts__picture">
                            <Sprite
                              src={icons[id]}
                              color={
                                id === current ? colors[slot] : sourceColors[id]
                              }
                            />
                          </div>
                          <Stack.Item grow>
                            <Box bold>{data.labels[id]}</Box>
                            <Box>{status(id)}</Box>
                          </Stack.Item>
                        </Stack>
                      </Button>
                    ))}
                    {current ? (
                      <Button
                        fluid
                        selected={!selected}
                        textAlign="center"
                        tooltip="В свободную руку или на пол"
                        onClick={() => {
                          setBefore(false);
                          setChoice({ finish: '', revision, source: '' });
                        }}
                      >
                        Снять деталь
                      </Button>
                    ) : (
                      <Box color="label">{occupied?.[slot] || 'Свободно'}</Box>
                    )}
                  </Stack>
                )}
              </Section>
            </Stack.Item>
            <Stack.Item>
              <Section title="Покраска">
                <Stack align="center">
                  <Stack.Item grow>
                    <Button
                      fluid
                      textAlign="center"
                      disabled={!!paintHint}
                      aria-disabled={!!paintHint}
                      selected={painting}
                      onClick={() => {
                        if (!spray || paintHint) return;
                        setBefore(false);
                        setChoice({
                          finish: current,
                          revision,
                          source: spray.source,
                          color: spray.color,
                        });
                      }}
                    >
                      {painting ? 'Примерка цвета' : 'Примерить цвет'}
                    </Button>
                  </Stack.Item>
                  {spray && (
                    <Stack.Item>
                      <ColorBox color={spray.color} mr={1} />
                      {spray.color.toUpperCase()}
                    </Stack.Item>
                  )}
                </Stack>
                {paintHint && <Box mt={1}>{paintHint}</Box>}
              </Section>
            </Stack.Item>
          </Stack>
          <Section className="RimParts__footer">
            <Stack align="center">
              <Button
                disabled={changing || !removable}
                onClick={() => act('strip', { revision })}
              >
                Разобрать всё
              </Button>
              {!!restore && (
                <Button
                  disabled={changing || !!unavailable}
                  onClick={() => act('assemble', { revision })}
                >
                  Собрать обратно
                </Button>
              )}
              <Stack.Item grow>
                <div role="status">
                  <Box color={missing.length || needsBarrel ? 'bad' : 'label'}>
                    {statusMessage()}
                  </Box>
                </div>
              </Stack.Item>
              {changing && (
                <>
                  <Button onClick={clear}>Отменить</Button>
                  <Button
                    disabled={!canSave}
                    aria-disabled={!canSave}
                    onClick={commit}
                  >
                    {painting
                      ? 'Покрасить'
                      : !selected
                        ? 'Снять'
                        : current
                          ? 'Заменить'
                          : 'Установить'}
                  </Button>
                </>
              )}
            </Stack>
          </Section>
        </div>
      </Window.Content>
    </Window>
  );
}
