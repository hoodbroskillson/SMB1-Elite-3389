# SMB1 Elite 3389

**Super Mario Bros. (World) · Credits warp TAS · 56.390 seconds**

[Watch the MP4 with both controllers](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/Elite-3389-inputs.mp4) · [Download the FM2 replay](https://raw.githubusercontent.com/hoodbroskillson/SMB1-Elite-3389/main/elite-3389.fm2) · [See all 902 input changes](input-edits.csv)

Elite ties [AIOvernight’s 3,389-frame run](https://gist.github.com/AIOvernight/65898d18d25662f37e641ae35c3b9e48) with **1,110 fewer button frames**. The final line of text appears one frame earlier, and the game finishes the ending sequence one frame earlier. Both changes happen after the timer stops.

| Measurement | AIOvernight | Elite | Difference |
|---|---:|---:|---:|
| Timed frames | 3,389 | 3,389 | Tie |
| Held button frames | 2,949 | 1,839 | 37.6% fewer |
| Controller frames with opposite directions | 59 | 26 | 55.9% fewer |
| First frame with the final line | 4,157 | 4,156 | 1 frame earlier |
| Ending complete | 4,219 | 4,218 | 1 frame earlier |

The timer counts from the first Start press on frame 40 through World 8 victory on frame 3,428, including both frames. Frame numbers start at zero after the FM2 startup marker. The reference replay was extended with 1,300 neutral frames to show its full ending.

Holding Right and B for ten frames counts as 20 button frames. Each controller counts separately. Opposite directions means Left and Right or Up and Down held together on one controller. See the [input metrics](metrics.csv) for the intermediate version that first achieved the earlier ending.

## Play the run

Open the FM2 in a compatible emulator with your own unmodified NTSC World cartridge. Start from power-on, enable two controllers, and allow simultaneous opposite directions. P2 is active only on frames 3,424 through 3,428. The video shows the full ending with the timer frozen at victory.

## Check the results

From the downloaded repository, run `python verify.py` with Python 3.10 or newer. This checks file hashes, inputs and saved replay evidence without running an emulator. To compare directly with the original, run `python verify.py path/to/3389.fm2`.

For a fresh replay with PowerShell 7 and BizHawk 2.3.2, supply the folder containing the BizHawk DLL directory and the path to your cartridge dump.

```powershell
pwsh -NoProfile -File replay.ps1 elite-3389.fm2 "C:/path/to/BizHawk" "C:/path/to/smb.nes"
```

RatNES matched all 2,048 RAM bytes on every frame in fast and cycle-by-cycle playback. QuickNES and BizHawk NesHawk confirmed the finish. See the [timing report](timing.json), [NesHawk checkpoints](neshawk.json), and [ending text check](text-check.json).

## Credits

Based on AIOvernight’s controller movie and the work of [RatNES contributors](https://github.com/mikolalysenko/ratnes/tree/a9a27f961646adcd0bff1a8ce755232cd8376a13). The five-agent search found the earlier ending. The Elite search reduced the inputs while preserving it. [RatNES license](ratnes-LICENSE.txt)
