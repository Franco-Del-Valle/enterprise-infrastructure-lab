# OU Creation and 100 User Automation - Windows Server Core Lab
# Author: Franco Del Valle

# 1. Define credentials and target path
$pw = ConvertTo-SecureString "LinkNet.2026*" -AsPlainText -Force
$path = "OU=LinkNet_Users,DC=ghost,DC=local"

# 2. Create the Organizational Unit
New-ADOrganizationalUnit -Name "LinkNet_Users" -Path "DC=ghost,DC=local"

# 3. Bulk creation loop (Manual input simulation)
for ($i=1; $i -le 100; $i++) {
    $n = "user" + $i.ToString("000")
    New-ADUser -Name $n -SamAccountName $n -Path $path -AccountPassword $pw -Enabled $true -ChangePasswordAtLogon $true
}

# 4. Final validation of the first 15 objects
Get-ADUser -Filter * -SearchBase $path | select Name, SamAccountName, Enabled | select -First 15
