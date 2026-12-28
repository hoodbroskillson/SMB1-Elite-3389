# SMB1 Elite Plus · 3,389 frames

**Super Mario Bros. (World) · Credits warp TAS · 56.390 seconds**

[Watch Elite Plus with both controllers](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/elite-plus/Elite-Plus-3389.mp4) · [Download the FM2 replay](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/elite-plus/elite-plus-3389.fm2) · [See all 503 changes from Elite](elite-plus/changes.csv)

**Elite Plus cuts 570 held button frames from Elite (31.0%)** while keeping the same time and ending. It uses 57.0% fewer held button frames than [AIOvernight’s original run](https://gist.github.com/AIOvernight/65898d18d25662f37e641ae35c3b9e48). All three runs tie at 3,389 frames. Both Elite runs show the final line and complete the ending one frame earlier than the original, after the timer stops.

| Measurement | AIOvernight | Elite | Elite Plus |
|---|---:|---:|---:|
| Timed frames | 3,389 | 3,389 | 3,389 |
| Held button frames | 2,949 | 1,839 | **1,269** |
| Controller frames with opposite directions | 59 | 26 | **22** |
| Frames where either controller changed | 591 | 481 | **434** |
| First frame with the final line | 4,157 | 4,156 | 4,156 |
| Ending complete | 4,219 | 4,218 | 4,218 |

The timer counts from the first Start press on frame 40 through World 8 victory on frame 3,428, including both frames. Frame numbers start at zero after the FM2 startup marker. The reference replay was extended with 1,300 neutral frames to show its full ending.

Holding Right and B for ten frames counts as 20 button frames. Each controller counts separately. Opposite directions means Left and Right or Up and Down held together on one controller. See the [input metrics](metrics.csv) for the intermediate version that first achieved the earlier ending.

## Replay files

| Version | Video | Controller movie | Input comparison |
|---|---|---|---|
| [Elite Plus](elite-plus/) | [MP4](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/elite-plus/Elite-Plus-3389.mp4) | [FM2](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/elite-plus/elite-plus-3389.fm2) | [503 edits from Elite](elite-plus/changes.csv) |
| Original Elite | [MP4](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/Elite-3389-inputs.mp4) | [FM2](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/elite-3389.fm2) | [902 edits from AIOvernight](input-edits.csv) |

Open the FM2 in a compatible emulator with your own unmodified NTSC World cartridge. Start from power-on, enable two controllers, and allow simultaneous opposite directions. P2 is active only on frames 3,424 through 3,428. The video shows the full ending with the timer frozen at victory.

## Check the results

From the repository root, run `python verify.py` with Python 3.10 or newer. This checks both releases, their file hashes, the saved replay evidence and every edit from Elite to Elite Plus. To also compare Elite with AIOvernight’s original, run `python verify.py path/to/3389.fm2`.

For a fresh replay with PowerShell 7 and BizHawk 2.3.2, supply the folder containing the BizHawk DLL directory and the path to your cartridge dump.

```powershell
pwsh -NoProfile -File replay.ps1 elite-plus/elite-plus-3389.fm2 "C:/path/to/BizHawk" "C:/path/to/smb.nes"
```

RatNES matched all 2,048 RAM bytes on every frame in fast and cycle-by-cycle playback. QuickNES and BizHawk NesHawk confirmed the finish. See the [Elite Plus results](elite-plus/results.json) and [NesHawk checkpoints](elite-plus/neshawk.json). The original Elite [timing report](timing.json), [checkpoints](neshawk.json) and [ending text check](text-check.json) remain available.

## Credits

Based on AIOvernight’s controller movie and the work of [RatNES contributors](https://github.com/mikolalysenko/ratnes/tree/a9a27f961646adcd0bff1a8ce755232cd8376a13). The five-agent search found the earlier ending. The Elite search reduced the inputs while preserving it. [RatNES license](ratnes-LICENSE.txt)
