Import-Module ActiveDirectory

$BaseOU = "OU=Cuebond Staff,DC=Cuebond,DC=Local"

$Departments = @("Finance", "HR", "IT", "Management")

foreach ($Department in $Departments) {

    $OUPath = "OU=$Department,$BaseOU"

    if (-not (Get-ADOrganizationalUnit -Identity $OUPath -ErrorAction SilentlyContinue)) {

        New-ADOrganizationalUnit -Name $Department -Path $BaseOU

        Write-Host "Created OU: $Department"
    }
}