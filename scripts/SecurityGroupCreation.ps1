Import-Module ActiveDirectory

$GroupOU = "OU=Groups,DC=Cuebond,DC=Local"

$Groups = @(
    "Finance Admin"
    "Finance Users"
    "HR Admins"
    "HR Users"
    "IT Admin"
    "IT Users"
    "Managers"
)

foreach ($Group in $Groups) {

    if (-not (Get-ADGroup -Filter "Name -eq '$Group'")) {

        New-ADGroup -Name $Group `
            -GroupScope Global `
            -GroupCategory Security `
            -Path $GroupOU

        Write-Host "Created group: $Group"
    }
}