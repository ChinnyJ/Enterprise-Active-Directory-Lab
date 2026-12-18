Import-Module ActiveDirectory

$Users = Import-Csv "C:\Scripts\new_employees.csv"

$Password = Read-Host "Enter password for new users" -AsSecureString

$BaseOU = "OU=Cuebond Staff,DC=Cuebond,DC=Local"

$Departments = @("Finance", "HR", "IT", "Management")

foreach ($User in $Users) {

    $Department = $User.Department.Trim()

    # Check department
    if ($Department -notin $Departments) {
        Write-Host "Invalid department: $Department"
        continue
    }

    $OUPath = "OU=$Department,$BaseOU"

    # Check if user already exists
    if (Get-ADUser -Filter "SamAccountName -eq '$($User.SamAccountName)'") {
        Write-Host "$($User.SamAccountName) already exists"
        continue
    }

    # Create user with CSV attributes
    New-ADUser `
        -Name "$($User.FirstName) $($User.LastName)" `
        -GivenName $User.FirstName `
        -Surname $User.LastName `
        -DisplayName $User.DisplayName `
        -SamAccountName $User.SamAccountName `
        -UserPrincipalName $User.UserPrincipalName `
        -EmailAddress $User.Email `
        -Department $User.Department `
        -Title $User.Title `
        -Office $User.Office `
        -City $User.City `
        -State $User.State `
        -Country $User.Country `
        -Manager $User.Manager `
        -Path $OUPath `
        -AccountPassword $Password `
        -Enabled ($User.Enabled -eq "TRUE")

    Write-Host "Created user: $($User.SamAccountName)"
}