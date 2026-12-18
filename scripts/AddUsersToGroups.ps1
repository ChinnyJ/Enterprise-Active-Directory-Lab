Import-Module ActiveDirectory

$Users = Import-Csv "C:\Scripts\new_employees.csv"

$Groups = @{
    Finance    = "Finance Users"
    HR         = "HR Users"
    IT         = "IT Users"
    Management = "Managers"
}

foreach ($User in $Users) {

    $Department = $User.Department.Trim()

    if ($Groups.ContainsKey($Department)) {

        $GroupName = $Groups[$Department]

        Add-ADGroupMember `
            -Identity $GroupName `
            -Members $User.SamAccountName

        Write-Host "Added $($User.SamAccountName) to $GroupName"
    }
}