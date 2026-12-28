# Elite Plus · Super Mario Bros. credits warp TAS

**3,389 frames (56.390 s) with 31.0% fewer held button frames than Elite.** This replay starts from the [published Elite controller movie](https://github.com/hoodbroskillson/SMB1-Elite-3389/blob/66fbff2f2776bbb844bdf48a47ed225aed10e451/elite-3389.fm2). The timed finish and the full ending both tie Elite.

[Watch with both controllers](Elite-Plus-3389.mp4) · [FM2 replay](elite-plus-3389.fm2) · [All 503 changed frames](changes.csv) · [Verification results](results.json)

| Measurement | AIOvernight | Elite | Elite Plus |
|---|---:|---:|---:|
| Timed frames | 3,389 | 3,389 | 3,389 |
| Held button frames | 2,949 | 1,839 | 1,269 |
| Controller frames with opposite directions | 59 | 26 | 22 |
| Controller frames with any input | 1,552 | 1,232 | 988 |
| Frames where either pad changed | 591 | 481 | 434 |
| Final text first visible | 4,157 | 4,156 | 4,156 |
| Ending complete | 4,219 | 4,218 | 4,218 |

The timer includes Start on frame 40 and World 8 victory on frame 3,428. Numbers start at zero after the FM2 startup marker. Holding Right and B for ten frames counts as 20 held button frames. Left plus Right or Up plus Down counts once per controller per frame.

## What changed

The search released buttons for groups of frames, tested shorter combinations and merged neighboring inputs. A different movement path could qualify if it reached the same milestones and completed the ending. The first edit is on frame 199 and the last on 3,359. All five two-controller frames at the finish are unchanged.

Cutting and merging inputs near the finish did not produce a verified 3,388. This search does not establish a lower bound.

## Replay and verification

Use your unmodified NTSC World cartridge, power-on playback, two controllers and simultaneous opposite directions. There are no save states in the movie.

Run `python verify.py` with Python 3.10+ to check the files and recorded results. To compare every edit against the original Elite replay, use `python verify.py path/to/elite-3389.fm2`. To replay in BizHawk 2.3.2 with PowerShell 7, use the command below.

```powershell
pwsh -NoProfile -File replay.ps1 elite-plus-3389.fm2 "C:/path/to/BizHawk" "C:/path/to/smb.nes"
```

RatNES fast and cycle-by-cycle replay matched on every RAM byte. QuickNES and BizHawk NesHawk confirmed the timing. QuickNES checked the final line against the original Elite pixels through frame 4,299.

Thanks to [AIOvernight](https://gist.github.com/AIOvernight/65898d18d25662f37e641ae35c3b9e48) for the underlying run and [Mikola Lysenko and contributors](https://github.com/mikolalysenko/ratnes) for RatNES. See the [RatNES license](ratnes-LICENSE.txt).
