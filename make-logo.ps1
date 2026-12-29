Add-Type -AssemblyName System.Drawing
$source = [System.Drawing.Bitmap]::new((Resolve-Path 'logo-original.png').Path)
$result = [System.Drawing.Bitmap]::new($source.Width,$source.Height,[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
for ($y=0; $y -lt $source.Height; $y++) {
 for ($x=0; $x -lt $source.Width; $x++) {
  $c=$source.GetPixel($x,$y)
  if (($c.R -gt 205) -and ([Math]::Abs($c.R-$c.G) -lt 12) -and ([Math]::Abs($c.G-$c.B) -lt 12)) { $result.SetPixel($x,$y,[System.Drawing.Color]::Transparent) } else { $result.SetPixel($x,$y,$c) }
 }
}
$crop=$result.Clone([System.Drawing.Rectangle]::new(100,82,345,305),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$crop.Save((Join-Path (Get-Location) 'public/logo.png'),[System.Drawing.Imaging.ImageFormat]::Png)
$mark=$result.Clone([System.Drawing.Rectangle]::new(127,88,116,123),[System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$mark.Save((Join-Path (Get-Location) 'public/mark.png'),[System.Drawing.Imaging.ImageFormat]::Png)
$source.Dispose()
$result.Dispose()
