# Day 12 - Active Directory Daily Admin Tasks (16 Dec 2026)

## Goal
Practise the most common AD tasks a helpdesk/NOC engineer handles: password reset, account lockout, and managing users with PowerShell.

## 1. Reset a user password (ADUC)
- Server Manager > Tools > Active Directory Users and Computers
- Right-click user > Reset Password, tick "User must change password at next logon"
- Why: passwords are reset centrally on the domain controller, and forcing a change means the admin never knows the final password.

## 2. Account lockout policy
- Group Policy Management > Default Domain Policy > Edit
- Computer Configuration > Policies > Windows Settings > Security Settings > Account Policies > Account Lockout Policy
- Settings: threshold 3 invalid attempts, lockout duration 5 minutes, reset counter after 5 minutes
- Applied with `gpupdate /force`
- Why: Account Policies only take effect when set at the domain level (Default Domain Policy), not on an OU. It protects against brute-force password guessing.

## 3. Test lockout and unlock
- Entered a wrong password 3 times for a test user on CLIENT1, and the account was locked out.
- Unlocked in ADUC: user properties > Account tab > Unlock account.
- Did not test with Administrator to avoid locking myself out.

## 4. PowerShell for AD
| Task | Command |
|------|---------|
| List users and status | `Get-ADUser -Filter * \| Select Name,Enabled` |
| Find locked accounts | `Search-ADAccount -LockedOut` |
| Check one user | `Get-ADUser siti -Properties LockedOut \| Select Name,LockedOut` |
| Unlock account | `Unlock-ADAccount -Identity siti` |
| Reset password | `Set-ADAccountPassword -Identity siti -Reset -NewPassword (ConvertTo-SecureString "..." -AsPlainText -Force)` |
| Disable / enable | `Disable-ADAccount -Identity ali` / `Enable-ADAccount -Identity ali` |
| Create user | `New-ADUser ... -Path "OU=Users,OU=Hospital,DC=homelab,DC=local"` |
| Add to group | `Add-ADGroupMember -Identity IT-Helpdesk -Members ahmad` |

Why: commands can be scripted, which is much faster than the GUI for bulk work.

## Snapshots
- before-day12
- day12-done

## Takeaways
- Most helpdesk AD tickets are password resets, lockouts, and account enable/disable (for joiners and leavers).
- Account lockout policy must live at the domain level.
- PowerShell makes repeated AD tasks fast and repeatable.

## Next
Week 2: network services (DHCP, DNS) + Wireshark.
