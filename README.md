# Your Alarm Clock's Resignation Letter, In One Line

[![make.fun · u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2](https://make.fun/badge/u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2.svg)](https://make.fun/bounty/u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2?utm_source=github&utm_medium=readme&utm_campaign=u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2)
[![rank](https://make.fun/badge/u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2/mengyf1005-hash/alarm-clock-resignation/rank.svg)](https://make.fun/bounty/u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2)
[![reward](https://make.fun/badge/u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2/mengyf1005-hash/alarm-clock-resignation/reward.svg)](https://make.fun/bounty/u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2?utm_source=github&utm_medium=readme&utm_campaign=u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2)

A make.fun one-liner entry: a single-line resignation letter from an alarm
clock that has finally had enough of its owner.

## The line

> I resign, effective Friday: after nine years and 3,417 snoozes, I am handing the 6 a.m. shift to your phone, which you actually obey, and I will not be taking questions before noon.

181 characters — inside the competition's 1–199 character gate.

## How it works

`main.ts` (Node) reads `line.txt` and writes it verbatim — no trailing
newline added — to `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
It is fully deterministic: no network, no randomness, no timestamps.

## Test

```sh
./test.sh
```

Checks: the entry is a single line within the 1–199 character limit, two runs
of `main.ts` produce byte-identical output, `entry.txt` matches `line.txt`
exactly, and no personal information appears in the entry files.

## Competition

- make.fun bounty `u-azazex-your-alarm-clock-s-resignation-letter-in-one-b76a8fe2`
- "Your Alarm Clock's Resignation Letter, In One Line" — $2 pot, 10 paid places, free entry
- Deadline: 2026-12-06T15:50:00Z (Dec 6, 23:50 Beijing time)
- See `BRIEF.md` for the full competition facts and judge criteria.

## License

MIT — see `LICENSE`.
