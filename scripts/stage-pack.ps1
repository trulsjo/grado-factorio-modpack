<#
.SYNOPSIS
    Stages one pack, with every mod it needs, into one mods directory that Factorio or the shared
    load harness can take as it stands. Exit 0 means every member is there at its resolved release
    and the pack and the packs under it are zipped beside them.

.DESCRIPTION
    THE INSTALL STEP OF EVERY LOAD (#24), so it is the same each time and a failed load is a
    dependency failure rather than an install mistake. It writes no code of its own for the
    members or the packs: resolving, fetching, packing and loading are the shared tools', ruled
    on #16 and, for packing, #64.

      resolve   vendor/grado-factorio-tools/scripts/resolve-modpack.ps1 picks the exact release of
                every member of the pack's closure, for the pack's own factorio_version and the
                game build, and writes the picks to a pin file, <ModsDirectory>.pins.psd1 beside
                the mods directory: .mod-cache/<Pack>.pins.psd1 by default. A directory named
                with -ModsDirectory gets its own, so the default one is left alone (#143).
      fetch     fetch-mods.ps1 there fetches those releases, and only those, by way of the shared
                mod store, and fills -ModsDirectory from it, as THE STORE below says.
      stage     pack-mods.ps1 there zips the pack, and every pack under it in the chain, as
                <name>_<version>.zip beside them, holding <name>/. The version is read from the
                pack's info.json; the files are git's tracked set under the pack directory, so an
                untracked file is left out and reported, and a pack directory outside a git work
                tree is refused.

    The result goes to the harness unchanged: load-harness.ps1 <ModsDirectory>, printed at the end.

    THE STORE (#440). fetch-mods.ps1 keeps one copy of a mod version for all the projects on the
    machine; its header says where, and what a copy is. The default directory, .mod-cache/<Pack>, is
    filled with links to those copies, so A FILE EDITED IN A LINKED MOD IS EDITED FOR EVERY SET, OF
    ANY PROJECT, THAT LINKS TO THAT COPY.
    A directory named with -ModsDirectory gets real copies: it may be a player's own mods directory,
    where the game could change the store through a link. The packs' zips are real files in both.
    Removing a link here leaves the store's copy. prune-mod-store.ps1 there lists the copies no set
    links to, and deletes them with -Remove.

    STAGING TWICE IS SAFE. A pack's previous zip or directory in -ModsDirectory -- any version --
    is removed once the new zip is written, so Factorio never has two to choose between: the packer
    removes the zips, and this script the <name> and <name>_<version> directories, which the
    packer leaves alone.
    A member is fetched as a directory named <name>, which fetch-mods.ps1 replaces; any
    <name>_<version>.zip or <name>_<version> directory of that member is removed before the fetch,
    as the mod manager installs them that way.

    A MEMBER THE PACK HAS DROPPED IS REMOVED, from the default directory only (#60). Before the
    fetch, any mod in .mod-cache/<Pack> -- directory, link or zip -- that is not in the pack's
    resolved set or its chain goes, so a reused directory never loads a mod the pack no longer has.
    So does the whole .zips an older fetch-mods.ps1 left there, which the fetch no longer reads
    (#440). A -ModsDirectory you name is never pruned: it may be a player's mods directory. For the
    same reason a .mod-cache/<Pack> that is itself a link is refused before anything is written; a
    .mod-cache that is one is not.

    NAMES ARE COMPARED CASE-SENSITIVELY, as Factorio compares them -- on 2.0.77 a zip or directory
    named Alpha holding a mod named alpha is refused "(case sensitive!)" -- and as the portal does,
    which on 2026-10-01 answered /api/mods/Krastorio2 with 200 and /api/mods/krastorio2 with 404.
    So Alpha and alpha are two mods. Every step that removes something compares this way (#68): the
    packer's one-copy rule, the pack-directory cleanup, a member's versioned copies and the dropped
    mods, so staging one must neither remove the other's copies nor keep the other as a member. So
    does the pack-name check (#78): the name asked for, the name in info.json and the directory must
    agree in case, so grado_abc inside Grado_ABC/ is refused. On Windows that also refuses -Pack or
    a dependency line naming grado_abc. A case-sensitive filesystem does not find that directory at
    all, so there -Pack is refused as an unknown pack and the dependency line is not taken for a
    pack. The game-mod list (base, space-age, ...) is matched in exact case too, as
    resolve-modpack.ps1 has matched it since trulsjo/grado-factorio-tools#28 (#88); both scripts
    take the list and the rule from the shared game-mods.ps1 (#99). That the game itself compares
    its own mods this way is measured too (trulsjo/grado-factorio-tools#46, #107): Factorio 2.0.77
    refuses a dependency spelled Space-Age, Base, Quality or Elevated-Rails and loads one spelled
    space-age; game-mods.ps1 has the run. A mandatory line naming Space-Age fails the resolve, so
    the stage stops there, whether the pack or a member declares it. Every other name in a member's
    dependency lines is matched in exact case too, as the resolver's header says: a member asking
    for krastorio2 is not satisfied by a Krastorio2 already picked. It is reported because the
    portal does not serve that spelling, so the stage stops there as well; if the portal ever served
    both, it would resolve to the other mod, silently. Neither script names such a line as a wrong
    case; only a game mod is detected as one. A `?`, `(?)` or `!` line that differs from a member
    only in case does not match that member, so it is checked against nothing: `! Lib` beside a
    picked `lib` is not a violation. The game agrees, as the resolver's header records (Factorio
    2.0.77, measured headless on 2026-10-02). (Until 2026-10-03 this paragraph ended "What neither
    script checks is the case of any other name in a member's dependency lines: the resolver matches
    those without regard to case inside a closure, as its header says, so a member asking for
    krastorio2 is taken as satisfied by Krastorio2." Tools 6847e8a made that false; #101 brought it
    in when it moved the tools from fcbda7d.)

    FACTORIO TAKES THE TARGET AS ITS MODS DIRECTORY, on the one run checked (2.0.77 headless,
    Grado_NonChanging, 2026-09-24, #59). The fetch of that day left its zips in a .zips
    subdirectory, and the game passed over it without a word: no log line, no mod-list.json entry.
    It then enabled every mod it found, and space-age, quality and elevated-rails with them.

    IT REFUSES A MALFORMED PACK. Every info.json in the chain is checked as strict JSON, and for a
    name that matches its directory in case, before anything is fetched: a comment or a trailing
    comma fails here, not inside the game. So does an info.json that is JSON but not an object, a
    version that is not x.y.z, and one with no `name`, `version` or `factorio_version` key in that
    exact case (#111): a pack spelling a key `"Name"`, `"Version"` or `"Factorio_Version"` is
    refused as having no such key, in a message naming the info.json and the key and saying that
    keys match case exactly. Until 2026-10-04 this check looked its keys up without regard to
    case, so such a pack passed it and was refused only by the packer, after the resolve and the
    whole fetch. The game refuses a lone `"Name"` or `"Version"` (Factorio 2.0.77, measured in
    pack-mods.ps1's header). It reads `"Factorio_Version"` as no key at all: a mod `probe-line`
    with that key alone, and a mod with no such key, are both refused "Incompatible Factorio
    version (current: 2.0, required: 0.12)" (Factorio 2.0.77, through load-harness.ps1,
    2026-10-04). The run is kept nowhere but here. To repeat it: a directory `probe-line` holding
    only an info.json with name `probe-line`, version `1.0.0`, title, author, `"dependencies":
    ["base"]` and `"Factorio_Version": "2.0"`, loaded with `load-harness.ps1 -Mods <its parent>`.
    A key that is there with an empty value is refused too, as an empty factorio_version; what
    the game does with one was not measured. Two keys that differ only in case, `"Name"` beside
    `name`, are refused here too, naming the info.json: this script reads the file into an object
    that cannot hold both. The packer packs such a file and the game reads the lower-case key, as
    its header says; no pack has one.

    WHAT IT DOES NOT DO. It modifies no info.json. It never loads the game. It does not remove a
    member a pack has since dropped from a -ModsDirectory you named and reuse across membership
    changes; delete that directory to start clean. Fetching needs the mod-portal credentials
    Factorio stores in player-data.json -- fetch-mods.ps1 names the cause if they are missing.

.PARAMETER Pack
    The pack to stage, by name: one of the Grado_* directories at the repository root.

.PARAMETER ModsDirectory
    Where the set goes. Defaults to .mod-cache/<Pack> under the repository root, which is
    git-ignored, and the only directory pruned of mods the pack has dropped and filled with links.
    A directory named here is never pruned and gets real copies. Point it at a Factorio mods
    directory to install there instead; the pin file then goes beside it, as mods.pins.psd1. One
    directory per pack: staging a second pack into the same directory leaves the first pack's
    members there too, which for Grado_ABCX and Grado_ABCS is a set that must never exist.

.PARAMETER Build
    The game build to resolve for, e.g. 2.0.77. Defaults to the version of the installed game's
    base mod, found through -FactorioExe.

.PARAMETER FactorioExe
    Path to Factorio.exe, read only to default -Build. Defaults as load-harness.ps1 does.

.PARAMETER SelfTest
    Prove the staging half can fail and passes what it should, against fixture packs in a temp
    directory. No network, no game, but it needs git and an initialised tools submodule
    (git submodule update --init): it runs the shared fetcher, on a store in that temp directory,
    the packer and the load-harness library, and stops with that command if the submodule is
    missing. If git runs but cannot initialise the fixture
    repository, it stops with "the self-test needs git"; if git is not installed, PowerShell stops
    it first, with its own error naming git.

.EXAMPLE
    pwsh -File scripts/stage-pack.ps1 Grado_ABC

.EXAMPLE
    pwsh -File scripts/stage-pack.ps1 Grado_NonChanging -ModsDirectory "$env:APPDATA\Factorio\mods"

.EXAMPLE
    pwsh -File scripts/stage-pack.ps1 -SelfTest
#>

#Requires -Version 7
[CmdletBinding()]
param(
    [Parameter(Position = 0)] [string] $Pack,
    [string] $ModsDirectory,
    [string] $Build,
    [string] $FactorioExe,
    [switch] $SelfTest
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ROOT  = Split-Path $PSScriptRoot -Parent
$TOOLS = Join-Path $ROOT 'vendor/grado-factorio-tools/scripts'
# The game's own mods and their exact-case rule, shared with the resolver so the two agree (#99).
# Checked first, by the later of the two files: a submodule pinned before it, or not initialised,
# has no mod-store-lib.ps1.
if (-not (Test-Path -LiteralPath (Join-Path $TOOLS 'mod-store-lib.ps1'))) {
    throw "The shared tools at $TOOLS are missing or out of date. Run: git submodule update --init"
}
. (Join-Path $TOOLS 'game-mods.ps1')
. (Join-Path $TOOLS 'mod-store-lib.ps1')

# For the self-test's reading of the zips; the packing is pack-mods.ps1's.
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Get-RequiredName {
    <#  The mod names an info.json requires: bare and `~` lines, not `?`, `(?)` or `!`.  #>
    param([Parameter(Mandatory)] $Info)
    foreach ($d in @($Info.PSObject.Properties['dependencies']?.Value)) {
        if (-not $d -or $d -match '^\s*(\?|!|\(\?\))') { continue }
        ($d -replace '^\s*~\s*' -split '\s*(<=|>=|<|>|=)')[0].Trim()
    }
}

function Read-PackInfo {
    <#  A pack's info.json, refused with a reason if it is missing, not strict JSON, not a JSON
        object, without a `name`, `version` or `factorio_version` key in exact case, holding two
        keys that differ only in case, named for another pack than its directory, without an
        x.y.z version, or with an empty factorio_version.  #>
    param([Parameter(Mandatory)] [string] $Root, [Parameter(Mandatory)] [string] $Name)

    $path = Join-Path $Root "$Name/info.json"
    if (-not (Test-Path -LiteralPath $path)) {
        $known = @(Get-ChildItem -LiteralPath $Root -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'info.json') } | ForEach-Object Name)
        throw "No pack '$Name'. Packs: $($known -join ', ')."
    }
    $text = Get-Content -LiteralPath $path -Raw
    if (-not (Test-Json -Json $text -ErrorAction SilentlyContinue)) {
        throw "$path is not valid JSON, so it is not staged: Factorio would refuse it. Strict JSON -- no comments, no trailing commas."
    }
    # Read with exact-case keys first, as the game reads them and as pack-mods.ps1 and the load
    # harness do: the object below finds "Name" when asked for name, so without this a wrong-case
    # key passed here and was refused only by the packer, after the resolve and the fetch (#111).
    $exact = $text | ConvertFrom-Json -AsHashtable -NoEnumerate
    if ($exact -isnot [System.Collections.IDictionary]) { throw "$path is not a JSON object." }
    foreach ($key in 'name', 'version', 'factorio_version') {
        if (-not $exact.ContainsKey($key)) { throw "$path has no ""$key"" key; keys match case exactly." }
    }
    try { $info = $text | ConvertFrom-Json }
    catch { throw "$path cannot be read here, so it is not staged: $($_.Exception.Message)" }
    $field = { param($n) $info.PSObject.Properties[$n]?.Value }
    # Case-sensitive, as Factorio compares mod names: the name asked for, the info.json and the
    # directory on disk must all agree. Windows finds Grado_ABC when asked for grado_abc, so the
    # directory is matched by its name as it is on disk.
    if ((& $field 'name') -cne $Name) { throw "$path names itself '$(& $field 'name')', not '$Name'." }
    if (-not @(Get-ChildItem -LiteralPath $Root -Directory | Where-Object Name -ceq $Name)) {
        throw "$path is found, but its directory is not named '$Name' in that case: Factorio compares mod names case-sensitively."
    }
    if ((& $field 'version') -notmatch '^\d+\.\d+\.\d+$') { throw "$path has no version of the form x.y.z." }
    if (-not (& $field 'factorio_version')) { throw "$path has an empty factorio_version." }
    $info
}

function Get-PackChain {
    <#  The pack and every pack under it: its required dependencies that are packs here, walked
        down. Each as @{ Name; Info; Directory }, the pack first.  #>
    param([Parameter(Mandatory)] [string] $Root, [Parameter(Mandatory)] [string] $Name)

    $chain = [ordered]@{}
    $queue = [System.Collections.Generic.Queue[string]]::new()
    $queue.Enqueue($Name)
    while ($queue.Count) {
        $n = $queue.Dequeue()
        if ($chain.Contains($n)) { continue }
        $info = Read-PackInfo -Root $Root -Name $n
        $chain[$n] = @{ Name = $n; Info = $info; Directory = Join-Path $Root $n }
        foreach ($dep in Get-RequiredName $info) {
            if (Test-Path -LiteralPath (Join-Path $Root "$dep/info.json")) { $queue.Enqueue($dep) }
        }
    }
    @($chain.Values)
}

function Test-FolderLink {
    <#  Whether $Item is a symbolic link that leads to no file: one to a folder, or one whose folder
        is gone, which off Windows is a file here and not a container
        (trulsjo/grado-factorio-tools#648).  #>
    param([Parameter(Mandatory)] [IO.FileSystemInfo] $Item)

    $Item.LinkType -eq 'SymbolicLink' -and -not [IO.File]::Exists($Item.ResolveLinkTarget($true).FullName)
}

function Remove-VersionedCopy {
    <#  Remove every <name>_<x.y.z>.zip and <name>_<x.y.z> directory of one mod from $Directory.
        A neighbour whose name only starts the same, or differs only in case, stays.  #>
    param([Parameter(Mandatory)] [string] $Directory, [Parameter(Mandatory)] [string] $Name)

    $pattern = '^' + [regex]::Escape($Name) + '_\d+\.\d+\.\d+(\.zip)?$'
    Get-ChildItem -LiteralPath $Directory | Where-Object { $_.Name -cmatch $pattern } |
        ForEach-Object { Remove-Item -LiteralPath $_.FullName -Recurse -Force }
}

function Remove-DroppedMod {
    <#  Remove from $Directory the .zips an older fetch-mods.ps1 left in it, and every mod not named
        in $Keep: a directory, a link to one, or a .zip, whose name less any _<x.y.z> is not kept.
        Other dot-entries and other files, such as mod-list.json, stay, and so does a link to such
        a file. A mod whose name differs from a kept one only in case is not kept.  #>
    param([Parameter(Mandatory)] [string] $Directory, [Parameter(Mandatory)] [string[]] $Keep)

    $zips = Join-Path $Directory '.zips'
    if (Test-Path -LiteralPath $zips) { Remove-Item -LiteralPath $zips -Recurse -Force }
    Get-ChildItem -LiteralPath $Directory -Force |
        Where-Object { $_.Name -notlike '.*' -and ($_.PSIsContainer -or (Test-FolderLink $_) -or $_.Extension -eq '.zip') } |
        Where-Object { ($_.Name -replace '(_\d+\.\d+\.\d+)?(\.zip)?$') -cnotin $Keep } |
        ForEach-Object { Remove-Item -LiteralPath $_.FullName -Recurse -Force }
}

function Get-PinFile {
    <#  Where the resolve writes the pin file and the fetch reads it: <dir>.pins.psd1, beside the
        mods directory. With no -ModsDirectory that is .mod-cache/<Pack>.pins.psd1, as it always
        was; a directory named elsewhere gets its own, so a stage there leaves the pin file of a
        recorded load alone (#143).  #>
    param([Parameter(Mandatory)] [string] $Root, [Parameter(Mandatory)] [string] $Pack, [string] $ModsDirectory)

    if (-not $ModsDirectory) { $ModsDirectory = Join-Path $Root ".mod-cache/$Pack" }
    $ModsDirectory.TrimEnd('\', '/') + '.pins.psd1'
}

function Get-StageTarget {
    <#  Where a stage goes, as @{ Directory; Default }: .mod-cache/<Pack> under $Root, which is this
        script's own to prune, or the directory the user named, which is not. Throws on one in the
        mod store, by its path or through a link: the fetcher refuses it too, but only after the
        pin file is written and the default directory pruned. Throws too where .mod-cache/<Pack>
        is itself a link: what it leads to is not this script's to prune.  #>
    param(
        [Parameter(Mandatory)] [string] $Root,
        [Parameter(Mandatory)] [string] $Pack,
        [string] $ModsDirectory,
        [string] $StoreDirectory = (Get-DefaultModStore)
    )

    $default = -not $ModsDirectory
    if ($default) { $ModsDirectory = Join-Path $Root ".mod-cache/$Pack" }
    # Absolute, so the zip written through .NET and the moves through PowerShell agree on where.
    $directory = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ModsDirectory)
    if ($StoreDirectory) {
        $end = [IO.Path]::DirectorySeparatorChar
        $real, $store = $directory, $StoreDirectory | ForEach-Object { "$((Get-RealPath $_).TrimEnd($end))$end" }
        if ($real.StartsWith($store, ($IsWindows ? [StringComparison]::OrdinalIgnoreCase : [StringComparison]::Ordinal))) {
            throw "$directory is in the mod store at $StoreDirectory. Nothing was staged; use a directory outside it."
        }
    }
    $to = $default ? [IO.DirectoryInfo]::new($directory).LinkTarget : $null
    if ($to) {
        throw "$directory is a link, to $to, and a stage there would delete the mods the pack does not have. Nothing was staged; remove the link, or name the directory with -ModsDirectory."
    }
    @{ Directory = $directory; Default = $default }
}

function Install-Member {
    <#  Fill $Target with the members $PinFile pins for the pack, by fetch-mods.ps1. The pack's
        chain, $Chain, is kept too where the default directory is pruned. $StoreDirectory is for the
        self-test, which never uses the real store.  #>
    param(
        [Parameter(Mandatory)] [hashtable] $Target,
        [Parameter(Mandatory)] [string] $PinFile,
        [Parameter(Mandatory)] [hashtable[]] $Chain,
        [string] $StoreDirectory
    )

    $pack = $Chain[0].Name
    New-Item -ItemType Directory -Path $Target.Directory -Force | Out-Null
    $members = @((Import-PowerShellDataFile -LiteralPath $PinFile).Sets[$pack])
    if ($Target.Default) { Remove-DroppedMod -Directory $Target.Directory -Keep @($members.Name; $Chain.Name) }
    foreach ($m in $members) { Remove-VersionedCopy -Directory $Target.Directory -Name $m.Name }
    $fetch = @{ PinFile = $PinFile; Set = $pack; CacheDirectory = $Target.Directory; Link = $Target.Default }
    if ($StoreDirectory) {
        $fetch.StoreDirectory = $StoreDirectory
        # The fetcher wants a path even for a Git pin, and has no default one without %APPDATA%.
        $fetch.PlayerDataPath = Join-Path (Split-Path $StoreDirectory) 'no-player-data.json'
    }
    & (Join-Path $TOOLS 'fetch-mods.ps1') @fetch
}

function Install-PackZip {
    <#  Zip each pack into $ModsDirectory with the shared packer, pack-mods.ps1, which also deletes
        each pack's other <name>_<x.y.z>.zip there. It leaves directories alone, so an unpacked
        <name> or <name>_<x.y.z> directory of a pack -- which the game would see beside the zip --
        is removed here, once the zips are written.  #>
    [CmdletBinding()]
    param([Parameter(Mandatory)] [hashtable[]] $Chain, [Parameter(Mandatory)] [string] $ModsDirectory)

    & (Join-Path $TOOLS 'pack-mods.ps1') -OutputDirectory $ModsDirectory @($Chain | ForEach-Object Directory)
    foreach ($name in $Chain.Name) {
        # -cmatch, as the packer's one-copy rule: Factorio compares mod names case-sensitively.
        $pattern = '^' + [regex]::Escape($name) + '(_\d+\.\d+\.\d+)?$'
        Get-ChildItem -LiteralPath $ModsDirectory | Where-Object { ($_.PSIsContainer -or (Test-FolderLink $_)) -and $_.Name -cmatch $pattern } |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName -Recurse -Force }
    }
}

function Invoke-SelfTest {
    param([Parameter(Mandatory)] [string] $temp)

    $root = Join-Path $temp 'repo'
    $mods = Join-Path $temp 'mods'
    $write = {
        param($name, $body)
        New-Item -ItemType Directory -Path (Join-Path $root $name) -Force | Out-Null
        Set-Content -LiteralPath (Join-Path $root "$name/info.json") -Value $body -NoNewline
    }
    & $write 'Low'  '{"name":"Low","version":"0.2.0","factorio_version":"2.0","dependencies":["base >= 2.0.0","lib"]}'
    & $write 'Mid'  '{"name":"Mid","version":"0.1.0","factorio_version":"2.0","dependencies":["base","~ Low >= 0.1.0","? Side","! Enemy"]}'
    & $write 'High' '{"name":"High","version":"1.4.2","factorio_version":"2.0","dependencies":["Mid","space-age"]}'
    & $write 'Side' '{"name":"Side","version":"0.1.0","factorio_version":"2.0","dependencies":[]}'
    & $write 'Enemy' '{"name":"Enemy","version":"0.1.0","factorio_version":"2.0","dependencies":[]}'
    & $write 'Commented' "{`"name`":`"Commented`",`"version`":`"0.1.0`" /* no */}"
    & $write 'Trailing' '{"name":"Trailing","version":"0.1.0",}'
    & $write 'Liar' '{"name":"Other","version":"0.1.0","factorio_version":"2.0"}'
    & $write 'Cased' '{"name":"cased","version":"0.1.0","factorio_version":"2.0"}'
    & $write 'Lineless' '{"name":"Lineless","version":"0.1.0"}'
    # A key in another case than the game reads: Factorio 2.0.77 refuses a lone "Name" or
    # "Version" (pack-mods.ps1's header has the run), and PowerShell's objects would find them.
    & $write 'NameKey' '{"Name":"NameKey","version":"0.1.0","factorio_version":"2.0"}'
    & $write 'VersionKey' '{"name":"VersionKey","Version":"0.1.0","factorio_version":"2.0"}'
    & $write 'LineKey' '{"name":"LineKey","version":"0.1.0","Factorio_Version":"2.0"}'
    & $write 'Listed' '[{"name":"Listed","version":"0.1.0","factorio_version":"2.0"}]'
    & $write 'Blank' '{"name":"Blank","version":"0.1.0","factorio_version":""}'
    & $write 'Paired' '{"Name":"Other","name":"Paired","version":"0.1.0","factorio_version":"2.0"}'
    $git = { git @args; if ($LASTEXITCODE -ne 0) { throw "git $args failed; the self-test needs git." } }
    # The shared packer zips git's tracked set, so the fixture packs are tracked, and one file
    # beside them is not.
    & $git -C $root init --quiet
    & $git -C $root add -A
    Set-Content -LiteralPath (Join-Path $root 'High/notes.txt') -Value 'untracked'
    New-Item -ItemType Directory -Path $mods -Force | Out-Null
    # What a previous stage and a neighbour leave behind.
    Set-Content (Join-Path $mods 'Mid_0.0.9.zip') 'old'
    New-Item -ItemType Directory -Path (Join-Path $mods 'Mid'), (Join-Path $mods 'Mid_0.0.8') -Force | Out-Null
    Set-Content (Join-Path $mods 'Mid/info.json') '{"name":"Mid","version":"0.0.1"}'
    Set-Content (Join-Path $mods 'MidX_0.1.0.zip') 'a neighbour'
    # The one member of the pack Low, in a git repository of its own: a pin with a Git source needs
    # no portal. Its store is in $temp, never the real one.
    $lib = Join-Path $temp 'lib-source'
    $store = Join-Path $temp 'store'
    New-Item -ItemType Directory -Path $lib -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $lib 'info.json') -Value '{"name":"lib","version":"1.0.0","factorio_version":"2.0"}'
    & $git -C $lib init --quiet
    & $git -C $lib add -A
    & $git -C $lib commit --quiet -m 'lib'
    & $git -C $lib tag v1.0.0
    $libPins = Join-Path $temp 'lib.pins.psd1'
    Set-Content -LiteralPath $libPins -Value "@{ Sets = @{ Low = @( @{ Name = 'lib'; Version = '1.0.0'; Git = '$($lib.Replace("'", "''"))' } ) } }"
    $low = @(Get-PackChain -Root $root -Name 'Low')
    # A stage of Low, as the script's end makes it once the resolve has written the pin file.
    $stage = { param($target) Install-Member -Target $target -PinFile $libPins -Chain $low -StoreDirectory $store 6>$null; Install-PackZip -Chain $low -ModsDirectory $target.Directory 6>$null }
    $linkOf = { param($directory, $name) (Get-Item -LiteralPath (Join-Path $directory $name) -Force).LinkType }

    # info.json only, since git keeps its own files under $root/.git now.
    $infoHash = { Get-ChildItem -LiteralPath $root -Recurse -File -Filter info.json | Get-FileHash | ForEach-Object Hash }
    $before = @(& $infoHash)

    $refuses = { param($name, $pattern) try { $null = Get-PackChain -Root $root -Name $name; $false } catch { $_.Exception.Message -match $pattern } }

    $cases = @(
        @{ Name = 'the chain walks required and ~ packs down, not ?, ! or game mods'; Test = {
            (@(Get-PackChain -Root $root -Name 'High') | ForEach-Object Name) -join ',' -eq 'High,Mid,Low' } }
        @{ Name = 'an info.json with no dependencies requires nothing, not one empty name'; Test = {
            @(Get-RequiredName ('{"name":"Bare","version":"0.1.0"}' | ConvertFrom-Json)).Count -eq 0 } }
        @{ Name = 'an unknown pack is refused, naming the packs there are'; Test = {
            & $refuses 'Nope' "No pack 'Nope'\. Packs: .*High" } }
        @{ Name = 'an info.json with a comment is refused as not valid JSON'; Test = {
            & $refuses 'Commented' 'is not valid JSON' } }
        @{ Name = 'an info.json with a trailing comma is refused as not valid JSON'; Test = {
            & $refuses 'Trailing' 'is not valid JSON' } }
        @{ Name = 'an info.json naming another pack is refused'; Test = {
            & $refuses 'Liar' "names itself 'Other'" } }
        @{ Name = 'an info.json naming its pack in another case only is refused, naming both'; Test = {
            & $refuses 'Cased' "names itself 'cased'.*'Cased'" } }
        # What a dependency line or -Pack in the wrong case asks for. Windows finds the directory
        # anyway, so the name checks must refuse it; a case-sensitive filesystem does not, and
        # refuses it as an unknown pack. Each platform expects its own refusal.
        @{ Name = 'a pack asked for in another case than its directory is refused, though its info.json agrees'; Test = {
            & $refuses 'cased' $(if ($IsWindows) { "directory is not named 'cased'" } else { "No pack 'cased'" }) } }
        @{ Name = 'a pack asked for in another case than its info.json is refused'; Test = {
            & $refuses 'high' $(if ($IsWindows) { "names itself 'High', not 'high'" } else { "No pack 'high'" }) } }
        @{ Name = 'an info.json with no factorio_version is refused by name, not by StrictMode'; Test = {
            & $refuses 'Lineless' 'Lineless.info\.json has no "factorio_version" key' } }
        # The chain is read before the resolve and the fetch, so a refusal here is before both.
        @{ Name = 'an info.json whose only name key is "Name" is refused, naming the file, the key and the case rule'; Test = {
            & $refuses 'NameKey' 'NameKey.info\.json has no "name" key.*keys match case exactly' } }
        @{ Name = 'an info.json whose only version key is "Version" is refused the same way'; Test = {
            & $refuses 'VersionKey' 'VersionKey.info\.json has no "version" key.*keys match case exactly' } }
        @{ Name = 'an info.json whose only line key is "Factorio_Version" is refused the same way'; Test = {
            & $refuses 'LineKey' 'LineKey.info\.json has no "factorio_version" key.*keys match case exactly' } }
        @{ Name = 'an info.json that is JSON but not an object is refused by name'; Test = {
            & $refuses 'Listed' 'Listed.info\.json is not a JSON object' } }
        @{ Name = 'an info.json whose factorio_version is there and empty is refused as empty, not as missing'; Test = {
            & $refuses 'Blank' 'Blank.info\.json has an empty factorio_version' } }
        @{ Name = 'an info.json holding "Name" beside name is refused by name, not with a bare PowerShell error'; Test = {
            & $refuses 'Paired' 'Paired.info\.json cannot be read here' } }
        @{ Name = 'a member''s versioned zips and directories go before a fetch; its fetched directory and neighbours stay'; Test = {
            $d = Join-Path $temp 'member'
            New-Item -ItemType Directory -Path (Join-Path $d 'flib'), (Join-Path $d 'flib_0.16.1') -Force | Out-Null
            'x' | Set-Content (Join-Path $d 'flib_0.16.2.zip'); 'x' | Set-Content (Join-Path $d 'flibX_1.0.0.zip')
            Remove-VersionedCopy -Directory $d -Name 'flib'
            (@(Get-ChildItem -LiteralPath $d | ForEach-Object Name | Sort-Object) -join ',') -eq 'flib,flibX_1.0.0.zip' } }
        @{ Name = 'a mod the pack has dropped goes, in every shape; members, packs and non-mods stay'; Test = {
            $d = Join-Path $temp 'dropped'
            New-Item -ItemType Directory -Path (Join-Path $d 'flib'), (Join-Path $d 'Gone'), (Join-Path $d 'Gone_0.9.0') -Force | Out-Null
            'x' | Set-Content (Join-Path $d 'Gone_1.0.0.zip'); 'x' | Set-Content (Join-Path $d 'Mid_0.1.0.zip')
            'x' | Set-Content (Join-Path $d 'Some_Mod_2.0.1.zip'); '{}' | Set-Content (Join-Path $d 'mod-list.json')
            Remove-DroppedMod -Directory $d -Keep 'flib', 'Some_Mod', 'Mid'
            (@(Get-ChildItem -LiteralPath $d -Force | ForEach-Object Name | Sort-Object) -join ',') -eq 'flib,Mid_0.1.0.zip,mod-list.json,Some_Mod_2.0.1.zip' } }
        # Names differing only in case are two mods to Factorio, so each step is case-sensitive.
        # Distinct versions, since NTFS would take Flib_1.0.0.zip and flib_1.0.0.zip as one file.
        @{ Name = 'a member''s versioned copies go; a case-only neighbour''s stay'; Test = {
            $d = Join-Path $temp 'member-case'
            New-Item -ItemType Directory -Path (Join-Path $d 'Flib_0.9.0') -Force | Out-Null
            'x' | Set-Content (Join-Path $d 'flib_0.16.2.zip'); 'x' | Set-Content (Join-Path $d 'Flib_1.0.0.zip')
            Remove-VersionedCopy -Directory $d -Name 'flib'
            (@(Get-ChildItem -LiteralPath $d | ForEach-Object Name | Sort-Object) -join ',') -eq 'Flib_0.9.0,Flib_1.0.0.zip' } }
        @{ Name = 'a dropped mod whose name differs from a kept one only in case goes'; Test = {
            $d = Join-Path $temp 'dropped-case'
            New-Item -ItemType Directory -Path (Join-Path $d 'flib') -Force | Out-Null
            'x' | Set-Content (Join-Path $d 'Flib_1.0.0.zip')
            Remove-DroppedMod -Directory $d -Keep 'flib'
            (@(Get-ChildItem -LiteralPath $d -Force | ForEach-Object Name | Sort-Object) -join ',') -eq 'flib' } }
        @{ Name = 'the zip is named from info.json and holds <name>/info.json; an untracked file is reported and left out'; Test = {
            Install-PackZip -Chain (Get-PackChain -Root $root -Name 'High')[0] -ModsDirectory $mods -WarningVariable w -WarningAction SilentlyContinue 6>$null
            $a = [IO.Compression.ZipFile]::OpenRead((Join-Path $mods 'High_1.4.2.zip'))
            try { $entries = @($a.Entries | ForEach-Object FullName) } finally { $a.Dispose() }
            ($entries -join ',') -eq 'High/info.json' -and ($w -join ' ') -match 'notes\.txt' } }
        @{ Name = 'staging a chain twice leaves one copy of each pack: old zips and directories go, neighbours stay'; Test = {
            # The whole chain in one call, as a real stage makes it, with a stale directory of the
            # second pack too, so the cleanup is proven past the first.
            New-Item -ItemType Directory -Path (Join-Path $mods 'Low') -Force | Out-Null
            $chain = @(Get-PackChain -Root $root -Name 'Mid')
            Install-PackZip -Chain $chain -ModsDirectory $mods 6>$null
            Install-PackZip -Chain $chain -ModsDirectory $mods 6>$null
            $left = @(Get-ChildItem -LiteralPath $mods | ForEach-Object Name | Sort-Object)
            ($left -join ',') -eq 'High_1.4.2.zip,Low_0.2.0.zip,Mid_0.1.0.zip,MidX_0.1.0.zip' } }
        @{ Name = 'the load harness reads the staged zips as they stand'; Test = {
            . (Join-Path $TOOLS 'load-harness-lib.ps1')
            Remove-Item -LiteralPath (Join-Path $mods 'MidX_0.1.0.zip')
            $rows = @(Get-HarnessMods -Path $mods)
            (($rows | ForEach-Object { "$($_.Name) $($_.Version)" }) -join ',') -eq 'High 1.4.2,Low 0.2.0,Mid 0.1.0' } }
        # The stage hands one path to the resolve, which writes it, and to the fetch, which reads
        # it, so where that path points is where both go (#143).
        @{ Name = 'a stage with no -ModsDirectory puts its pin file beside the default cache, where it always went'; Test = {
            (Get-PinFile -Root $root -Pack 'High') -eq (Join-Path $root '.mod-cache/High.pins.psd1') } }
        @{ Name = 'Get-PinFile puts a named directory''s pin file beside it, and a write there leaves the default one byte for byte'; Test = {
            $default = Join-Path $root '.mod-cache/High.pins.psd1'
            New-Item -ItemType Directory -Path (Split-Path $default) -Force | Out-Null
            Set-Content -LiteralPath $default -Value '@{ Sets = @{ High = @() } }' -NoNewline
            $was = (Get-FileHash -LiteralPath $default).Hash
            $named = Join-Path $temp 'elsewhere'
            $pin = Get-PinFile -Root $root -Pack 'High' -ModsDirectory "$named/"
            Set-Content -LiteralPath $pin -Value 'written by the resolve'
            $pin -eq "$named.pins.psd1" -and (Get-FileHash -LiteralPath $default).Hash -eq $was } }
        @{ Name = 'the default directory is staged with links into the store, in place of a real copy too, and its pack zip is a real file'; Test = {
            $t = Get-StageTarget -Root (Join-Path $temp 'linked') -Pack 'Low'
            New-Item -ItemType Directory -Path (Join-Path $t.Directory 'lib') -Force | Out-Null
            Set-Content (Join-Path $t.Directory 'lib/info.json') '{"name":"lib","version":"1.0.0"}'
            & $stage $t
            $to = [string] (Get-Item -LiteralPath (Join-Path $t.Directory 'lib')).Target
            (& $linkOf $t.Directory 'lib') -and $to.StartsWith($store) -and
                (Test-Path -LiteralPath (Join-Path $t.Directory 'lib/info.json')) -and
                (Test-Path -LiteralPath (Join-Path $t.Directory 'Low_0.2.0.zip')) -and -not (& $linkOf $t.Directory 'Low_0.2.0.zip') } }
        @{ Name = 'a directory the user names gets real copies and no link, is not pruned, and keeps its .zips'; Test = {
            $t = Get-StageTarget -Root (Join-Path $temp 'unused') -Pack 'Low' -ModsDirectory (Join-Path $temp 'named')
            New-Item -ItemType Directory -Path (Join-Path $t.Directory '.zips'), (Join-Path $t.Directory 'Mine') -Force | Out-Null
            'x' | Set-Content (Join-Path $t.Directory '.zips/lib_0.9.0.zip')
            & $stage $t
            (@(Get-ChildItem -LiteralPath $t.Directory -Force | ForEach-Object Name | Sort-Object) -join ',') -eq '.zips,lib,Low_0.2.0.zip,Mine' -and
                -not (Get-ChildItem -LiteralPath $t.Directory -Force | Where-Object LinkType) -and
                (Test-Path -LiteralPath (Join-Path $t.Directory 'lib/info.json')) -and
                (Test-Path -LiteralPath (Join-Path $t.Directory '.zips/lib_0.9.0.zip')) } }
        @{ Name = 'staging the default directory leaves no .zips there'; Test = {
            $t = Get-StageTarget -Root (Join-Path $temp 'zips') -Pack 'Low'
            New-Item -ItemType Directory -Path (Join-Path $t.Directory '.zips') -Force | Out-Null
            'x' | Set-Content (Join-Path $t.Directory '.zips/lib_1.0.0.zip')
            & $stage $t
            (@(Get-ChildItem -LiteralPath $t.Directory -Force | ForEach-Object Name | Sort-Object) -join ',') -eq 'lib,Low_0.2.0.zip' } }
        @{ Name = 'removing a dropped member, a versioned copy or a pack''s old directory that is a link, a broken one too, leaves the store whole'; Test = {
            $t = Get-StageTarget -Root (Join-Path $temp 'links') -Pack 'Low'
            New-Item -ItemType Directory -Path $t.Directory -Force | Out-Null
            $kept = Join-Path $temp 'linked-to'
            foreach ($m in 'Gone', 'lib_0.9.0', 'Low', 'Broken', 'lib_0.8.0', 'Low_0.1.0') {
                New-Item -ItemType Directory -Path (Join-Path $kept "$m/sub") -Force | Out-Null
                'x' | Set-Content (Join-Path $kept "$m/sub/a.lua")
                New-Item -ItemType ($IsWindows ? 'Junction' : 'SymbolicLink') -Path (Join-Path $t.Directory $m) -Target (Join-Path $kept $m) | Out-Null
            }
            foreach ($m in 'Broken', 'lib_0.8.0', 'Low_0.1.0') { Remove-Item -LiteralPath (Join-Path $kept $m) -Recurse -Force }
            & $stage $t
            (@(Get-ChildItem -LiteralPath $t.Directory -Force | ForEach-Object Name | Sort-Object) -join ',') -eq 'lib,Low_0.2.0.zip' -and
                @('Gone', 'lib_0.9.0', 'Low' | Where-Object { Test-Path -LiteralPath (Join-Path $kept "$_/sub/a.lua") }).Count -eq 3 } }
        @{ Name = 'a directory in the mod store is refused, by its path and through a link, and nothing there is touched; one beside it is not'; Test = {
            $s = Join-Path $temp 'guarded'
            New-Item -ItemType Directory -Path (Join-Path $s 'kept'), (Join-Path $temp 'into/.mod-cache') -Force | Out-Null
            New-Item -ItemType ($IsWindows ? 'Junction' : 'SymbolicLink') -Path (Join-Path $temp 'into/.mod-cache/Low') -Target $s | Out-Null
            $inStore = { param($to) try { $null = Get-StageTarget -Root (Join-Path $temp 'into') -Pack 'Low' -ModsDirectory $to -StoreDirectory $s; $false } catch { $_.Exception.Message -match 'is in the mod store at' } }
            (& $inStore '') -and (& $inStore $s) -and (& $inStore (Join-Path $s 'mine')) -and -not (& $inStore "$s-beside") -and
                (@(Get-ChildItem -LiteralPath $s -Force | ForEach-Object Name) -join ',') -eq 'kept' } }
        @{ Name = 'a default directory that is itself a link is refused, a broken one too; below a linked .mod-cache, or named, it is not'; Test = {
            $link = { param($at, $to) New-Item -ItemType ($IsWindows ? 'Junction' : 'SymbolicLink') -Path $at -Target $to | Out-Null }
            $own, $moved, $gone = 'own', 'moved', 'gone' | ForEach-Object { Join-Path $temp "elsewhere-$_" }
            New-Item -ItemType Directory -Path $own, (Join-Path $moved 'Low'), $gone, (Join-Path $temp 'redirected/.mod-cache'), (Join-Path $temp 'whole') -Force | Out-Null
            & $link (Join-Path $temp 'redirected/.mod-cache/Low') $own
            & $link (Join-Path $temp 'redirected/.mod-cache/Mid') $gone
            Remove-Item -LiteralPath $gone
            & $link (Join-Path $temp 'whole/.mod-cache') $moved
            $isLink = { param($in, $name, $to) try { $null = Get-StageTarget -Root (Join-Path $temp $in) -Pack $name -ModsDirectory $to -StoreDirectory $store; $false } catch { $_.Exception.Message -match 'is a link, to .*elsewhere-(own|gone)' } }
            $refused = @((& $isLink 'redirected' 'Low'), (& $isLink 'redirected' 'Mid'))
            $taken = @((Get-StageTarget -Root (Join-Path $temp 'whole') -Pack 'Low' -StoreDirectory $store),
                (Get-StageTarget -Root (Join-Path $temp 'redirected') -Pack 'Low' -ModsDirectory (Join-Path $temp 'redirected/.mod-cache/Low') -StoreDirectory $store))
            $refused -notcontains $false -and $taken[0].Default -and -not $taken[1].Default } }
        # Making a symbolic link on Windows takes administrator rights.
        if (-not $IsWindows) { @{ Name = 'a symbolic link to a file stays, named as a pack too; one whose folder is gone goes'; Test = {
            $d = Join-Path $temp 'file-links'
            New-Item -ItemType Directory -Path $d -Force | Out-Null
            Set-Content (Join-Path $temp 'settings') 'mine'
            foreach ($l in 'mod-list.json', 'Low') { New-Item -ItemType SymbolicLink -Path (Join-Path $d $l) -Target (Join-Path $temp 'settings') | Out-Null }
            foreach ($l in 'Gone', 'Low_0.1.0') { New-Item -ItemType SymbolicLink -Path (Join-Path $d $l) -Target (Join-Path $temp 'no-such-folder') | Out-Null }
            Remove-DroppedMod -Directory $d -Keep 'Low'
            Install-PackZip -Chain $low -ModsDirectory $d 6>$null
            $left = @(Get-ChildItem -LiteralPath $d -Force | ForEach-Object Name)
            $left.Count -eq 3 -and -not (Compare-Object $left 'mod-list.json', 'Low', 'Low_0.2.0.zip') -and (Get-Content (Join-Path $temp 'settings')) -eq 'mine' } } }
        @{ Name = 'a plain file named as a pack, or as a version of it, stays beside the zip'; Test = {
            $d = Join-Path $temp 'plain'
            New-Item -ItemType Directory -Path $d -Force | Out-Null
            foreach ($f in 'Low', 'Low_0.1.0') { Set-Content (Join-Path $d $f) 'x' }
            Install-PackZip -Chain $low -ModsDirectory $d 6>$null
            -not (Compare-Object @(Get-ChildItem -LiteralPath $d | ForEach-Object Name) 'Low', 'Low_0.1.0', 'Low_0.2.0.zip') } }
        @{ Name = 'no info.json was modified'; Test = {
            -not (Compare-Object $before @(& $infoHash)) } }
    )

    $failures = 0
    $n = 0
    foreach ($c in $cases) {
        $n++
        $ok = try { [bool] (& $c.Test) } catch { Write-Host "    threw: $($_.Exception.Message)"; $false }
        Write-Host ("self-test {0}/{1}: {2} -- {3}" -f $n, $cases.Count, $c.Name, $(if ($ok) { 'ok' } else { 'FAILED' }))
        if (-not $ok) { $failures++ }
    }
    Write-Host ''
    if ($IsWindows) { Write-Host 'Not run on Windows: the case on symbolic links to files. CI runs it.' }
    if ($failures) { Write-Host "FAILED - self-test: $failures of $($cases.Count) case(s) did not hold."; exit 1 }
    Write-Host "OK - self-test passed: all $($cases.Count) cases."
    exit 0
}

if ($SelfTest) {
    # Its repositories are its own, whatever GIT_DIR or another of git's variables says.
    . (Join-Path $TOOLS 'git-environment-lib.ps1')
    $cleared = Clear-GitEnvironment
    # And its git settings: a hook, a filter, an ignore rule or signing of the user's would stop it,
    # the fetcher's own checkout too. The three paths lead nowhere, as git reads the user's ignore
    # and attributes files by default even with no setting that names them.
    $temp = Join-Path ([IO.Path]::GetTempPath()) "stage-pack-selftest-$([guid]::NewGuid().ToString('N').Substring(0, 8))"
    New-Item -ItemType Directory -Path $temp | Out-Null
    $none = "$($temp.Replace('\', '/'))/none"
    $config = Join-Path $temp 'gitconfig'
    Set-Content -LiteralPath $config -Value "[core]`n hooksPath = `"$none`"`n excludesFile = `"$none`"`n attributesFile = `"$none`"`n[user]`n name = selftest`n email = selftest@invalid"
    $own = @{ GIT_CONFIG_GLOBAL = $config; GIT_CONFIG_NOSYSTEM = '1'; GIT_ATTR_NOSYSTEM = '1' }
    $was = @{}
    foreach ($name in $own.Keys) { $was[$name] = [Environment]::GetEnvironmentVariable($name); [Environment]::SetEnvironmentVariable($name, $own[$name]) }
    try { Invoke-SelfTest -temp $temp }
    finally {
        foreach ($name in $own.Keys) {
            if ($null -eq $was[$name]) { Remove-Item -LiteralPath "Env:$name" } else { [Environment]::SetEnvironmentVariable($name, $was[$name]) }
        }
        Restore-GitEnvironment $cleared
        Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue
    }
}
if (-not $Pack) { throw 'Name the pack to stage, e.g. Grado_ABC. Or -SelfTest.' }

$chain = @(Get-PackChain -Root $ROOT -Name $Pack)
$line = $chain[0].Info.factorio_version
$offLine = @($chain | Where-Object { $_.Info.factorio_version -ne $line } | ForEach-Object { "$($_.Name) ($($_.Info.factorio_version))" })
if ($offLine) { throw "$Pack declares factorio_version $line, but packs under it do not: $($offLine -join ', ')." }
$target = Get-StageTarget -Root $ROOT -Pack $Pack -ModsDirectory $ModsDirectory
$ModsDirectory = $target.Directory
if (-not $Build) {
    . (Join-Path $TOOLS 'load-harness-lib.ps1')
    $data = Get-FactorioDataDirectory -FactorioExe (Resolve-FactorioExe -Path $FactorioExe)
    $Build = (Get-Content -LiteralPath (Join-Path $data 'base/info.json') -Raw | ConvertFrom-Json).version
}
# A 2.1 game does not load a mod declaring 2.0, so a set resolved across lines could never load.
if (-not $Build.StartsWith("$line.")) {
    throw "$Pack declares factorio_version $line, and build $Build is not on that line. Pass -Build $line.<n>, or run against a $line install."
}
$pinFile = Get-PinFile -Root $ROOT -Pack $Pack -ModsDirectory $ModsDirectory
New-Item -ItemType Directory -Path (Split-Path $pinFile) -Force | Out-Null

Write-Host "stage-pack: $Pack $($chain[0].Info.version), chain $(($chain | ForEach-Object Name) -join ' > '), line $line on build $Build"
Write-Host "  into $ModsDirectory"

# Both tools fail by throwing, and resolve-modpack.ps1 also by exit 1, so both are checked.
$global:LASTEXITCODE = 0
try { & (Join-Path $TOOLS 'resolve-modpack.ps1') -Line $line -Build $Build -PinFile $pinFile @($chain | ForEach-Object { Join-Path $_.Directory 'info.json' }) }
catch { Write-Host "  $($_.Exception.Message)"; $global:LASTEXITCODE = 1 }
if ($LASTEXITCODE) { Write-Host ''; Write-Host "FAILED - $Pack did not resolve on $Build; nothing fetched or staged."; exit 1 }

try { Install-Member -Target $target -PinFile $pinFile -Chain $chain }
catch { Write-Host "  $($_.Exception.Message)"; Write-Host ''; Write-Host "FAILED - the members of $Pack could not all be fetched; the packs were not staged."; exit 1 }

try { Install-PackZip -Chain $chain -ModsDirectory $ModsDirectory }
catch { Write-Host "  $($_.Exception.Message)"; Write-Host ''; Write-Host "FAILED - the packs may be partly staged; the members of $Pack are fetched."; exit 1 }

$bundled = @($chain | ForEach-Object { Get-RequiredName $_.Info } | Where-Object { (Test-GameMod $_) -and $_ -cne 'base' } | Sort-Object -Unique -CaseSensitive)
$with = if ($bundled) { " -With $($bundled -join ',')" } else { '' }
$exe = if ($FactorioExe) { " -FactorioExe `"$FactorioExe`"" } else { '' }
Write-Host ''
Write-Host "OK - $Pack staged with every member at its resolved release. To load it:"
Write-Host "  pwsh -File vendor/grado-factorio-tools/scripts/load-harness.ps1$exe$with `"$ModsDirectory`""
exit 0
