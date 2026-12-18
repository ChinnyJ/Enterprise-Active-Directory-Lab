Import-Module ActiveDirectory

$StaffOU = "OU=Cuebond Staff,DC=Cuebond,DC=Local"

Get-ADUser -Filter * -SearchBase $StaffOU -Properties Department, Title |
    Select-Object Name, SamAccountName, Department, Title, Enabled |
    Export-Csv "C:\Scripts\ADUsersReport.csv" -NoTypeInformation

Write-Host "User report exported successfully"