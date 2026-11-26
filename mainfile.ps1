Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$ekran = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$x = 50
$y = 50
$dx = 45
$dy = 45
$genislik = 320
$yukseklik = 140

for ($i = 1; $i -le 100; $i++) {
    $form = New-Object System.Windows.Forms.Form
    $form.Size = New-Object System.Drawing.Size($genislik, $yukseklik)
    $form.StartPosition = "Manual"
    $form.Location = New-Object System.Drawing.Point($x, $y)
    $form.FormBorderStyle = "FixedDialog"
    $form.MaximizeBox = $false
    $form.MinimizeBox = $false
    $form.TopMost = $true

    $pic = New-Object System.Windows.Forms.PictureBox
    $pic.Location = New-Object System.Drawing.Point(20, 20)
    $pic.Size = New-Object System.Drawing.Size(32, 32)

    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Location = New-Object System.Drawing.Point(65, 25)
    $lbl.Size = New-Object System.Drawing.Size(230, 40)

    if ($i % 2 -eq 0) {
        $form.Text = "Kritik Hata ($i/100)"
        $pic.Image = [System.Drawing.SystemIcons]::Error.ToBitmap()
        $lbl.Text = "Sistemde kritik bir hata oluştu!"
    } else {
        $form.Text = "Sistem Uyarısı ($i/100)"
        $pic.Image = [System.Drawing.SystemIcons]::Warning.ToBitmap()
        $lbl.Text = "Dikkat! Sistem uyarısı tespit edildi."
    }

    $btn = New-Object System.Windows.Forms.Button
    $btn.Text = "Tamam"
    $btn.Location = New-Object System.Drawing.Point(120, 70)
    $btn.Add_Click({ $this.FindForm().Close() })

    $form.Controls.Add($pic)
    $form.Controls.Add($lbl)
    $form.Controls.Add($btn)
    $form.Show()
    [System.Windows.Forms.Application]::DoEvents()

    $x += $dx
    $y += $dy

    if ($x + $genislik -ge $ekran.Width -or $x -le 0) { $dx = -$dx }
    if ($y + $yukseklik -ge $ekran.Height -or $y -le 0) { $dy = -$dy }

    Start-Sleep -Milliseconds 30
}

[System.Windows.Forms.Application]::Run()
