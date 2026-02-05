function Invoke-SetUserFTA
{
    # Create registry entry with value that prevents popup appearing on first use and every 10 uses
    $key = New-Item -Path "HKCU:\Software\Kolbicz IT\SetUserFTA" -Force
    New-ItemProperty -Path $key.PSPath -Name "RunCount" -PropertyType DWord -Value 0x13371337 -Force | Out-Null

    # Run native binary with passed through args
    Start-Process `
        -FilePath ".\bin\SetUserFTA.exe" `
        -NoNewWindow `
        -Wait `
        -ArgumentList $args `
        -WorkingDirectory (Get-Item .).FullName
    
    # Cleanup registry
    Remove-Item -Path $key.PSParentPath -Recurse -Force -ErrorAction Ignore | Out-Null
}

function Register-FileTypeAssociation
{
    param ([string] $ConfigFilePath)

    Invoke-SetUserFTA $ConfigFilePath
}

function Register-ProgID
{
    param (
        [string] $Name,
        [string] $Handler
    )

    # Issues with powershell + windows escaping when using Start-Process on native binaries 
    # combined with ProgIDTool using backslash for it's escape
    .\bin\ProgIDTool.exe "register" "HKCU" "$Name" "$Handler" "-force"
}

Register-ProgID -Name "7-Zip-ZStandard" -Handler '\"C:\Program Files\7-Zip-Zstandard\7zFM.exe\" \"%1\"'
# Irfanview already registers a progID in HKLM when installing
Register-ProgID -Name "NotepadPlusPlus" -Handler '\"C:\Program Files\Notepad++\notepad++.exe\" \"%1\"'

Register-FileTypeAssociation -ConfigFilePath .\file-type-association-config.txt

# 7-Zip

# Register-FileTypeAssociation -ConfigFilePath .\config\7zip.txt

# # Irfanview
# # Irfanview adds a progID itself in HKLM when installing
# Register-FileTypeAssociation -ConfigFilePath .\config\irfanview.txt

# # Notepad++

# Register-FileTypeAssociation -ConfigFilePath .\config\notepadplusplus.txt
