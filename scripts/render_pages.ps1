param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [int[]]$Pages
)

Add-Type -AssemblyName System.Runtime.WindowsRuntime
$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'
})[0]
$asTaskAction = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction'
})[0]

function Await($WinRtTask, $ResultType) {
    $asTask = $asTaskGeneric.MakeGenericMethod($ResultType)
    $netTask = $asTask.Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    $netTask.Result
}

[Windows.Storage.StorageFile,Windows.Storage,ContentType=WindowsRuntime] | Out-Null
[Windows.Data.Pdf.PdfDocument,Windows.Data.Pdf,ContentType=WindowsRuntime] | Out-Null
[Windows.Data.Pdf.PdfPageRenderOptions,Windows.Data.Pdf,ContentType=WindowsRuntime] | Out-Null
[Windows.Storage.Streams.InMemoryRandomAccessStream,Windows.Storage.Streams,ContentType=WindowsRuntime] | Out-Null

$pdfPath = (Resolve-Path 'source\WasSindUndWasSollenDieZahlen.pdf').Path
$outDir = New-Item -ItemType Directory -Force -Path 'tmp_pages'

$file = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($pdfPath)) ([Windows.Storage.StorageFile])
$pdfDoc = Await ([Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($file)) ([Windows.Data.Pdf.PdfDocument])
$total = $pdfDoc.PageCount
Write-Host "PDF Total Pages: $total"

if (-not $Pages -or $Pages.Count -eq 0) {
    $Pages = 1..$total
}

foreach ($p in $Pages) {
    if ($p -lt 1 -or $p -gt $total) {
        Write-Warning "Page $p out of range (1-$total), skipped."
        continue
    }
    $fileName = "p{0:D2}.png" -f $p
    $outPath = Join-Path $outDir.FullName $fileName

    if (Test-Path $outPath) {
        Write-Host "[$p/$total] Exists, skipped: $fileName"
        continue
    }

    $page = $pdfDoc.GetPage($p - 1)
    $opts = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $opts.DestinationWidth = [uint32]($page.Size.Width * 300.0 / 96.0)
    $opts.DestinationHeight = [uint32]($page.Size.Height * 300.0 / 96.0)
    $stream = New-Object Windows.Storage.Streams.InMemoryRandomAccessStream

    $renderTask = $asTaskAction.Invoke($null, @($page.RenderToStreamAsync($stream, $opts)))
    $renderTask.Wait(-1) | Out-Null

    $netStream = [System.IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($stream)
    $fs = [System.IO.File]::Create($outPath)
    $netStream.CopyTo($fs)

    $fs.Close()
    $netStream.Close()
    $stream.Dispose()
    $page.Dispose()

    Write-Host "[$p/$total] Rendered: $fileName"
}
Write-Host "All done!"