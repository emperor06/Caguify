param(
    [Parameter(Mandatory=$true)]
    [string]$FilePath
)

# Get directory and name
$Dir  = Split-Path -Path $FilePath -Parent
$Name = Split-Path -Path $FilePath -Leaf

# Switch to the directory (just like your pushd trick)
Push-Location $Dir

# Run curl and capture output
$URL = curl.exe -s -F "file=@$Name" https://0x0.st/

Pop-Location

if (-not $URL) {
    Add-Type -AssemblyName System.Windows.Forms
    [System.Windows.Forms.MessageBox]::Show(
        "Upload failed.",
        "0x0.st Error",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Error
    ) | Out-Null
    exit
}

# Copy to clipboard
Set-Clipboard -Value $URL

# GUI window with selectable text
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Caguify"
$form.Width = 500
$form.Height = 180
$form.StartPosition = "CenterScreen"

$label = New-Object System.Windows.Forms.Label
$label.Text = "URL (pomme-C-ifié):"
$label.AutoSize = $true
$label.Top = 20
$label.Left = 10
$form.Controls.Add($label)

$textbox = New-Object System.Windows.Forms.TextBox
$textbox.Multiline = $true
$textbox.ReadOnly = $true
$textbox.ScrollBars = "Vertical"
$textbox.Width = 460
$textbox.Height = 60
$textbox.Top = 45
$textbox.Left = 10
$textbox.Text = $URL
$form.Controls.Add($textbox)

$okButton = New-Object System.Windows.Forms.Button
$okButton.Text = "Caca"
$okButton.Width = 80
$okButton.Height = 25
$okButton.Top = 115
$okButton.Left = 200
$okButton.Add_Click({ $form.Close() })
$form.Controls.Add($okButton)

$form.Topmost = $true
$form.ShowDialog() | Out-Null
