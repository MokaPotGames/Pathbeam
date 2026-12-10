# Calculator and conversions

Type a sum into search and the answer is the first result. Pathbeam converts units too, such as kilometres to miles or Fahrenheit to Celsius. It works offline and is always on, with nothing to set up.

## Work something out

1. Open search and type a sum, such as `145 * 38 + (920 / 4)`.
2. The first result shows the answer, `= 5,740`, with what you typed below it.
3. Press <kbd>Enter</kbd> to copy the answer and close search.

Files whose names match what you typed are still listed below the answer.

The calculator works in the search window: in compact search, or on the **All** tab of enlarged search. It isn't in the File Explorer search panel.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-calculator.webp">
  <img src="../images/light/search-calculator.webp" alt="Compact search showing &quot;= 5,740&quot; as the first result" width="916">
</picture>

## What the answer row does

| To | Do this |
| --- | --- |
| Copy the answer and close search | Press <kbd>Enter</kbd>, or double-click the answer. |
| Copy the answer and keep search open | Press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, or right-click the answer and choose **Copy answer**. In enlarged search, the preview has a **Copy answer** button too. |

A short message below the search window confirms it, such as **Copied 5,740**.

- The answer is copied without thousands separators (`5740`), so it pastes cleanly into a spreadsheet or another calculator. It keeps all its digits, up to 15.
- A percentage is copied with its `%`. A conversion is copied as the number alone, without its unit.
- Below the answer, the row repeats what you typed. For `sin`, `cos` and `tan` it adds **in degrees** or **in radians**, and for a conversion it adds the rate, such as **1 km = 0.621371 mi**.

<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> is the **Copy selected path** shortcut, which you can change in **Settings → Shortcuts**. See [Keyboard shortcuts](../getting-started/keyboard-shortcuts.md).

## What you can type

### Arithmetic

- `+`, `-`, `*` and `/`. You can also use `×`, `÷` and `·`.
- Brackets: `(2 + 3) * 4`. A bracket you haven't closed yet is closed at the end, so the answer shows while you type.
- A number next to a bracket or a constant multiplies: `3(4 + 1)`, `2pi`.
- `mod` for the remainder: `10 mod 3` is 1. Negative numbers work as on a calculator: `-7 mod 3` is 2.
- Thousands separators (`1,000`) and scientific notation (`1e3`, `2.5E-3`).
- You can start with `=`, `what is`, `calculate` or `calc`, and end with `=` or `?`: `what is 2 + 2?`

### Percentages

- `18% of 240` works out a percentage of a number.
- Adding or taking away a percentage works as on a calculator: `50 + 10%` is 55, and `200 - 25%` is 150.
- Two percentages add as they are: `10% + 10%` is 20%.
- `45 is what percent of 180` and `what percent of 180 is 45` both answer 25%.

### Powers and roots

- `^` or `**` for powers: `5^4`, `2 ** 10`. You can also type `²` and `³`.
- Powers are worked out right to left, and before a minus sign: `2^3^2` is 2^9, and `-2^2` is -4.
- `sqrt` or `√` for a square root, `cbrt` for a cube root: `sqrt(256)`, `√81`, `cbrt 27`.

### Factorials

`7!`, `fact(5)` or `5 factorial`. Factorials work for whole numbers up to 170.

### Trigonometry

- `sin`, `cos` and `tan`, and their inverses `asin`, `acos` and `atan` (or `arcsin`, `arccos`, `arctan`). For hyperbolic functions, use `sinh`, `cosh` and `tanh`.
- Angles are in degrees unless you say otherwise: `sin(45)` is the sine of 45 degrees.
- An angle written with pi, or followed by `rad`, is in radians: `cos(pi / 3)`, `sin(1 rad)`.
- `deg`, `degrees` and `°` say degrees outright: `sin(45°)`.
- Inverse functions answer in degrees: `asin(1)` is 90.
- The row under the answer says whether Pathbeam read the angle **in degrees** or **in radians**.

### Logarithms and other functions

| Function | Does |
| --- | --- |
| `log` | Logarithm, base 10: `log(1000)` is 3. |
| `ln` | Natural logarithm: `ln(50)`. |
| `log(x, base)` | Logarithm in any base: `log(8, 2)` is 3. You can also type `log base 2 of 8`. |
| `exp` | e to the power: `exp(1)`. |
| `abs` | Without its sign: `abs(-4)` is 4. |
| `round` | Rounded to a whole number, or to some decimal places: `round(2.5)` is 3, `round(3.14159, 2)` is 3.14. |
| `floor`, `ceil` | Rounded down or up: `floor(3.7)` is 3, `ceil(3.2)` is 4. |
| `min`, `max` | The smallest or largest of a list: `max(3, 9, 4)` is 9. |

Some function names are also everyday words in file names, so `log`, `abs`, `round`, `floor`, `ceil`, `exp`, `min`, `max` and `fact` only work out with brackets or "of": `log(1000)` or `log of 1000`. That way `log 2024` and `round 2` stay searches. The others work without brackets: `sqrt 16`, `sin 30`, `ln 1`.

### Constants

`pi` (or `π`) and `e`: `2pi`, `e^2`.

### Maths in words

You can write sums in English words, alone or mixed with symbols:

| Words | Mean |
| --- | --- |
| `plus`, `minus`, `negative` | `+`, `-` |
| `times`, `multiplied by` | `*` |
| `divided by` | `/` |
| `percent`, `per cent`, `pct` | `%` |
| `modulo` | `mod` |
| `squared`, `cubed` | `²`, `³` |
| `to the power of`, `raised to`, `to the 10th power` | `^` |
| `square root of`, `cube root of` | `sqrt`, `cbrt` |
| `factorial`, `factorial of` | `!` |
| `sine of`, `cosine of`, `tangent of` | `sin`, `cos`, `tan` |
| `log base 2 of` | `log(…, 2)` |
| `half of`, `a quarter of`, `a third of` | `0.5 *`, `0.25 *`, `1/3 *` |
| `double`, `twice`, `triple` | `2 *`, `2 *`, `3 *` |

## Convert units

### How to ask

- An amount, a unit, then `in`, `to`, `into`, `as`, `=`, `->` or `→`, then the unit you want: `100 km in miles`, `350 F to C`.
- Ask the question: `how many cups in a litre`, `how many feet in a mile`.
- Leave out the amount to convert one of something: `km to miles`.
- Mix units of the same kind: `5 ft 11 in in cm`, `5'11" in cm`, `1 h 30 min in min`.
- The amount can be a sum: `2 * 3 km in m`.

The answer has six significant digits and the unit's symbol. A conversion that comes out as an exact whole number stays exact: `1 GB in KB` is 1,048,576 KB.

### Units you can use

Type a unit's symbol or its full name, singular or plural, in British or American spelling (`metres` or `meters`). Capitals don't matter.

| Kind | Units, with some other ways to write them |
| --- | --- |
| Length | `nm` (nanometres), `µm` or `um` (`micron`), `mm`, `cm`, `m`, `km`, `in` (`"`, `inch`), `ft` (`'`, `foot`, `feet`), `yd`, `mi` (`mile`), `nmi` (`nautical mile`) |
| Weight | `mg`, `g`, `kg` (`kilo`), `t` (`tonne`, `metric ton`), `oz`, `lb` (`lbs`, `pound`), `st` (`stone`), `short ton` (`us ton`), `long ton` (`imperial ton`, `uk ton`), `ton` |
| Volume | `ml` (`cc`, `cm3`), `cl`, `dl`, `l` (`litre`, `liter`), `m3`, `in3`, `ft3`, `gal` (`gallon`), `qt` (`quart`), `pt` (`pint`), `fl oz` (`fluid ounce`), `cup`, `metric cup`, `tbsp` (`tablespoon`), `tsp` (`teaspoon`) |
| Area | `mm2`, `cm2`, `m2` (`sq m`, `sqm`), `km2`, `ha` (`hectare`), `ac` (`acre`), `in2`, `ft2` (`sq ft`), `yd2`, `mi2` (`square mile`) |
| Speed | `m/s`, `km/h` (`kph`, `kmh`), `mph`, `kn` (`knot`, `kt`), `ft/s` (`fps`) |
| Time | `ms`, `s` (`sec`), `min`, `h` (`hr`, `hour`), `d` (`day`), `wk` (`week`), `mo` (`month`), `yr` (`year`) |
| Data | `bit`, `b` (`byte`), `kb`, `mb`, `gb`, `tb`, `pb` (also `kib`, `mib`, `gib`, `tib`, `pib`, `meg`, `gig`) |
| Temperature | `c` (`°c`, `celsius`), `f` (`°f`, `fahrenheit`), `k` (`kelvin`) |

- Data sizes count in 1024s, as File Explorer does: 1 KB is 1,024 bytes. `mb` and `MB` both mean megabytes; write `bit` or `bits` for bits.
- A year is 365.25 days, and a month is a twelfth of that.
- A `cup` is a US cup; a `metric cup` is 250 ml. Tablespoons and teaspoons are US measures.
- Temperatures have no rate line, since their scales start in different places.

### Gallons, pints and tons

Some units differ between countries. Pathbeam goes by the region your Windows format is set to:

- **Gallons, quarts, pints and fluid ounces** are imperial on a PC set to the UK or Ireland, and US everywhere else.
- **A ton** is a short ton (2,000 lb) on a PC set to the US, and a metric tonne everywhere else.

To choose, say which: `us gallon`, `imperial gallon` (or `uk gallon`), `us pint`, `imperial pint`, `short ton`, `long ton`, `metric ton`. The rate under the answer shows which one Pathbeam used, such as **1 US gal = 3.78541 L**.

> [!NOTE]
> Pathbeam doesn't convert currencies. Exchange rates change every day, and Pathbeam never goes online for them.

## Examples

All answers here are as an English (United States) PC shows them.

### Sums

| You type | Answer |
| --- | --- |
| `145 * 38 + (920 / 4)` | 5,740 |
| `145 × 38 + (920 ÷ 4)` | 5,740 |
| `0.1 + 0.2` | 0.3 |
| `1 / 3` | 0.3333333333 |
| `3(4 + 1)` | 15 |
| `(1 + 2` | 3 |
| `1,000 + 5` | 1,005 |
| `1e3 + 1` | 1,001 |
| `what is 2 + 2?` | 4 |
| `10 mod 3` | 1 |
| `-7 mod 3` | 2 |

### Percentages

| You type | Answer |
| --- | --- |
| `18% of 240` | 43.2 |
| `50 + 10%` | 55 |
| `200 - 25%` | 150 |
| `10% + 10%` | 20% |
| `10% of -50` | -5 |
| `45 is what percent of 180` | 25% |
| `what percent of 180 is 45` | 25% |
| `15 percent of 80` | 12 |

### Powers, roots and factorials

| You type | Answer |
| --- | --- |
| `5^4` | 625 |
| `2 ** 10` | 1,024 |
| `5²` | 25 |
| `2^3^2` | 512 |
| `-2^2` | -4 |
| `sqrt(256)` | 16 |
| `sqrt 16` | 4 |
| `√81` | 9 |
| `cbrt 27` | 3 |
| `7!` | 5,040 |
| `100!` | 9.332621544 × 10¹⁵⁷ |

### Trigonometry, logarithms and constants

| You type | Answer | Below the answer |
| --- | --- | --- |
| `sin(45)` | 0.7071067812 | sin(45) · in degrees |
| `sin(45°)` | 0.7071067812 | sin(45°) · in degrees |
| `sin 30` | 0.5 | sin 30 · in degrees |
| `cos(pi / 3)` | 0.5 | cos(pi / 3) · in radians |
| `sin(1 rad)` | 0.8414709848 | sin(1 rad) · in radians |
| `tan(45)` | 1 | tan(45) · in degrees |
| `asin(1)` | 90 | asin(1) · in degrees |
| `log(1000)` | 3 | |
| `log of 1000` | 3 | |
| `ln(50)` | 3.9120230054 | |
| `log(8, 2)` | 3 | |
| `e^2` | 7.3890560989 | |
| `2pi` | 6.2831853072 | |
| `abs(-4)` | 4 | |
| `round(2.5)` | 3 | |
| `max(3, 9, 4)` | 9 | |

### In words

| You type | Answer |
| --- | --- |
| `5 plus 3` | 8 |
| `6 times 7` | 42 |
| `84 divided by 4` | 21 |
| `9 squared` | 81 |
| `2 to the power of 10` | 1,024 |
| `what is the square root of 144` | 12 |
| `cube root of 27` | 3 |
| `half of 50` | 25 |
| `a third of 90` | 30 |
| `5 factorial` | 120 |
| `sine of 30` | 0.5 |
| `log base 2 of 8` | 3 |

### Conversions

| You type | Answer | Below the answer |
| --- | --- | --- |
| `100 km in miles` | 62.1371 mi | 1 km = 0.621371 mi |
| `km to miles` | 0.621371 mi | 1 km = 0.621371 mi |
| `convert 10 kg to lbs` | 22.0462 lb | 1 kg = 2.20462 lb |
| `5 ft 11 in in cm` | 180.34 cm | 1 ft = 30.48 cm |
| `how many feet in a mile` | 5,280 ft | 1 mi = 5,280 ft |
| `350 F to C` | 176.667 °C | |
| `100 degrees f in celsius` | 37.7778 °C | |
| `-40 c in f` | -40 °F | |
| `0 c to k` | 273.15 K | |
| `how many cups in a litre` | 4.22675 cup | 1 L = 4.22675 cup |
| `how many teaspoons in a tablespoon` | 3 tsp | 1 tbsp = 3 tsp |
| `1 gallon in litres` | 3.78541 L | 1 US gal = 3.78541 L |
| `1 imperial gallon in us gallons` | 1.20095 US gal | 1 imp gal = 1.20095 US gal |
| `1 ton in kg` | 907.185 kg | 1 short ton = 907.185 kg |
| `1 acre in m2` | 4,046.86 m² | 1 ac = 4,046.86 m² |
| `60 mph in km/h` | 96.5606 km/h | 1 mph = 1.60934 km/h |
| `1 h 30 min in min` | 90 min | 1 h = 60 min |
| `1 year in days` | 365.25 d | 1 yr = 365.25 d |
| `2 GB in MB` | 2,048 MB | 1 GB = 1,024 MB |
| `1 GB in KB` | 1,048,576 KB | 1 GB = 1,048,576 KB |
| `2 * 3 km in m` | 6,000 m | 1 km = 1,000 m |

On a PC set to the UK or Ireland, `1 gallon in litres` is 4.54609 L and `1 ton in kg` is 1,000 kg.

## Numbers in your format

Pathbeam reads and shows numbers the way your Windows region format writes them. Where a comma is the decimal mark, as in German:

- `1,5 + 2` is **3,5**.
- Separate a function's numbers with `;`: `log(8; 2)`.
- `3.000` is three thousand, as Pathbeam shows it there.

Digits typed full width, as Japanese and Chinese keyboards type them (`１＋１`), work too.

Answers are rounded to 15 significant digits, so `0.1 + 0.2` is 0.3, and show up to 10 decimal places. Very large or very small answers show as powers of ten, such as 9.332621544 × 10¹⁵⁷.

## What stays a search

Only text that's maths all the way through, with something to work out, gets an answer. These stay ordinary searches:

| You type | Why |
| --- | --- |
| `2024`, `-5`, `pi`, `10%` | Nothing to work out. |
| `2024 report`, `report 2`, `photos in paris` | Words that aren't maths. |
| `2024-12-06`, `06/12/2024`, `12/2024`, `2023-2024` | Dates and year spans. Put spaces round the minus to subtract: `2024 - 2023`. |
| `555-123-4567`, `1.2.3`, `1920x1080` | Phone and version numbers, and sizes. |
| `log 2024`, `round 2`, `max 10` | Functions that are also words need brackets. |
| `5e` | More often a name than 5 × e. |
| `100 km`, `4 to 6 weeks` | A conversion needs a unit on both sides. |
| `50 usd in eur` | No currencies. |
| `1 / 0`, `sqrt(-1)`, `tan(90)`, `171!` | No answer to show. |

> [!TIP]
> In search, `/` usually opens the list of filters. Between numbers it divides instead, so `920 / 4` works out. See [Filters and search syntax](filters.md).

---

[← Commands, windows and themes](commands-and-windows.md) · [Contents](../README.md) · [Search in File Explorer →](../windows/file-explorer.md)
