Второй реалм для «Осколков Эйвара» на Minecraft **1.21.4** (pack_format 61). Ничего в реалме 1 не меняется — контент аддитивный, namespace `eivar2`.

## Что качать

| Файл | Размер | Что это |
|---|---|---|
| [eivar2-realm2-1.0.zip](https://github.com/8953919964a-alt/pidor/raw/realm2-v1.0/realm2/releases/eivar2-realm2-1.0.zip) | 0.97 МБ | сам датапак — измерение `eivar2:realm2`, 40 шаблонов городов/деревень, 300 квестов, 150 мобов, 90 боссов, уровни 1–100 |
| [Oskolki_Eivara_7_realm2.zip](https://github.com/8953919964a-alt/pidor/raw/realm2-v1.0/realm2/releases/Oskolki_Eivara_7_realm2.zip) | 13.4 МБ | готовый мир «Осколки Эйвара 7» с уже включённым паком `eivar2` |

Ссылки выше ведут прямо на файл (GitHub отдаст их как скачивание). Если предпочитаешь страницу файла:
[eivar2-realm2-1.0.zip](https://github.com/8953919964a-alt/pidor/blob/arena/8e7c1e68-pidor/realm2/releases/eivar2-realm2-1.0.zip) ·
[Oskolki_Eivara_7_realm2.zip](https://github.com/8953919964a-alt/pidor/blob/arena/8e7c1e68-pidor/realm2/releases/Oskolki_Eivara_7_realm2.zip)

## Установка

**Датапак:** положить в `.minecraft/saves/<твой мир>/datapacks/`, один раз включить:

```
/datapack enable "file/eivar2-realm2-1.0.zip"
```

(либо включить на экране «Датапаки» при создании мира — ваниль не даёт включить пак в мире без читов).

**Готовый мир:** распаковать `Oskolki_Eivara_7_realm2.zip` в папку `saves/`.

## Команды

```
/execute in eivar2:realm2 run tp @s 0 200 0      # телепорт во 2 реалм
/function eivar2:realm/enter                     # вход + книга заданий + Осколок Реалма
/function eivar2:menu/open                       # меню 300 квестов
/function eivar2:menu/bosses                     # атлас боссов (кликабельный ТП)
/function eivar2:boss/tp/1                       # арена босса по номеру (1–90)
/function eivar2:help                            # шпаргалка в чат
```

## Боссы

У всех 90 боссов есть фиксированная небесная арена на высоте **y=200** — прилетаешь в точку, площадка 15×15 со стенами и золотым алтарем строится сама. Координаты всех боссов — в `realm2/docs/BOSSES.md`, в игре — в атласе.

Баланс продолжает реалм 1: уровень 30 = 88 051 опыта до следующего (как в реалме 1), 100 уровень = 70 894 610, всего 30→100 = 1 226 592 834. Подробности — `realm2/docs/BALANCE.md`.
