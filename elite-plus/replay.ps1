# PowerShell 7, BizHawk 2.3.2 DLLs and an unmodified Super Mario Bros. (World) iNES ROM.
# Replay the controller movie from startup and capture the two routes at equivalent checkpoints.
# Runs the managed NES core directly. No EmuHawk UI, settings, savestates or firmware files.
param(
    [Parameter(Mandatory, Position=0)][string]$Movie,
    [Parameter(Mandatory, Position=1)][string]$BizHawkPath,
    [Parameter(Mandatory, Position=2)][string]$Rom
)
$ErrorActionPreference = 'Stop'
$moviePath = (Resolve-Path -LiteralPath $Movie).ProviderPath
$romPath = (Resolve-Path -LiteralPath $Rom).ProviderPath
if ((Get-FileHash -LiteralPath $romPath -Algorithm SHA1).Hash -ne '33D23C2F2CFA4C9EFEC87F7BC1321CE3CE6C89BD') {
    throw 'Expected Super Mario Bros. (World) with its original iNES header.'
}
$dll = Join-Path (Resolve-Path -LiteralPath $BizHawkPath).ProviderPath 'dll'
foreach ($name in 'Common','Emulation.Common','Emulation.Cores','Client.Common') {
    $null = [Reflection.Assembly]::LoadFrom("$dll/BizHawk.$name.dll")
}
# NROM needs no optional firmware. Use the cartridge header for board detection.
if (-not ('NesReplayNoFirmware' -as [type])) {
    Add-Type -ReferencedAssemblies "$dll/BizHawk.Emulation.Common.dll","$dll/BizHawk.Common.dll" -TypeDefinition @'
using BizHawk.Emulation.Common;
public class NesReplayNoFirmware : ICoreFileProvider {
    public string PathSubfile(string a) => null;
    public string DllPath() => null;
    public string GetRetroSaveRAMDirectory() => null;
    public string GetRetroSystemPath() => null;
    public string GetGameBasePath() => null;
    public string GetFirmwarePath(string a, string b, bool r, string msg) => null;
    public byte[] GetFirmware(string a, string b, bool r, string msg) => null;
    public byte[] GetFirmwareWithGameInfo(string a, string b, bool r, out GameInfo gi, string msg) {
        gi = null;
        return null;
    }
}
'@
}
[BizHawk.Emulation.Cores.Nintendo.NES.NES+BootGodDB]::GetDatabaseBytes = {
    [Text.Encoding]::UTF8.GetBytes('<nes20db></nes20db>')
}
$comm = [BizHawk.Emulation.Common.CoreComm]::new({}, {})
$comm.CoreFileProvider = [NesReplayNoFirmware]::new()
$game = [BizHawk.Emulation.Common.GameInfo]::new()
$game.Name = 'Super Mario Bros.'
$game.System = 'NES'
# Keep the ROM detection log out of the JSON on stdout.
$stdout = [Console]::Out
try {
    [Console]::SetOut([IO.TextWriter]::Null)
    $machine = [BizHawk.Emulation.Cores.Nintendo.NES.NES]::new($comm, $game, [IO.File]::ReadAllBytes($romPath), $null, $null)
} finally {
    [Console]::SetOut($stdout)
}
try {
    if ($machine.Region.ToString() -ne 'NTSC') { throw 'NTSC required.' }
    $pad = [BizHawk.Client.Common.SimpleController]::new()
    $pad.Definition = $machine.ControllerDefinition
    $names = 'Right','Left','Down','Up','Start','Select','B','A'
    $ram = $machine.ram
    $frame = -1
    $watch = @(40,195,1200,2064,2606,2703,3027,3050,3068,3157,3215,3274,3311,3317,3318,3337,3338,3351,3352,3359,3404,3421,3422,3423,3424,3425,3426,3427,3428,3770,4156,4218,5388)
    $fields = @(0x770,0x772,0x75f,0x3ee,0x300,0x340,0x71c,0x1f,0x21,0x22,0x117,0x118,0x119,0x11a,0x11b,0x6ce,0xd6,0x88,0x8a,0x8b,0x787,0x703,0xd4,0x87,0x10,0x12,0x13,0xd5,0x25,0x86,0x75e,0x1d,0x6ff,0x702,0x57,0x400)
    $points = [ordered]@{}
    $reset = $false
    $start = $victory = $full = $null
    $lost = 0
    foreach ($s in [IO.File]::ReadLines($moviePath)) {
        if (-not $s.StartsWith('|')) { continue }
        # The first FM2 reset marker denotes startup. Sample 0 is the next line.
        if (-not $reset) {
            if ($s -ne '|1|........|........||') { throw 'Expected a blank reset row.' }
            $reset = $true
            continue
        }
        if ($s -cnotmatch '^\|0\|[.RLDUTSBA]{8}\|[.RLDUTSBA]{8}\|\|$') {
            throw "Expected two gamepads and no extra commands after sample $frame."
        }
        $frame++
        $pad.Clear()
        for ($i = 0; $i -lt 8; $i++) {
            if ($s[3+$i] -ne '.') { $pad.set_Item("P1 " + $names[$i], $true) }
            if ($s[12+$i] -ne '.') { $pad.set_Item("P2 " + $names[$i], $true) }
        }
        if ($null -eq $start -and ($pad.IsPressed('P1 Start') -or $pad.IsPressed('P2 Start'))) {
            $start = $frame
        }
        $null = $machine.FrameAdvance($pad, $false, $false)
        if ($watch -contains $frame) { $points[[string]$frame] = [int[]]$ram[$fields] }
        if ($ram[0x770] -eq 2 -and $ram[0x75f] -eq 7) {
            if ($null -eq $victory) { $victory = $frame }
            if ($null -eq $full -and $ram[0x772] -eq 4) { $full = $frame }
        } elseif ($null -ne $victory) { $lost++ }
    }
    if ($null -eq $start) { throw 'Missing Start input.' }
    [ordered]@{
        core = 'BizHawk NesHawk'
        sha256 = (Get-FileHash -LiteralPath $moviePath).Hash.ToLowerInvariant()
        samples = $frame + 1
        start = $start
        victory = $victory
        frames = if ($null -ne $victory) { $victory + 1 - $start }
        full_task = $full
        persistent = ($null -ne $victory -and $lost -eq 0)
        addresses = @($fields | ForEach-Object { '{0:X4}' -f $_ })
        checkpoints = $points
        last = [int[]]$ram[0x770,0x772,0x75f,0x75c]
    } | ConvertTo-Json -Depth 5
} finally {
    $machine.Dispose()
}


