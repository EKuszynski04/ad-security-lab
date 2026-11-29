# Set auditing rules for AD objects

# FS01 Workstation
$FS01 = "FS01"

# Run commands on FS01 to set share permissions

Invoke-Command -ComputerName $FS01 -Credential "SCHOOL\Administrator" -ScriptBlock {
    
    # Enable audit policy locally
    auditpol /set /subcategory:"File System" /success:enable /failure:enable
    
    # ExamPapers Folder
    $aclExam = Get-Acl "C:\Files\ExamPapers"

    $auditRuleExam =New-Object System.Security.AccessControl.FileSystemAuditRule("Everyone", "ReadData, WriteData, ExecuteFile, Delete", "ContainerInherit, ObjectInherit", "None", "Success, Failure")

    $aclExam.SetAuditRule($auditRuleExam)

    Set-Acl "C:\Files\ExamPapers" $aclExam

    # StaffData Folder
    $aclStaff = Get-Acl "C:\Files\StaffData"

    $auditRuleStaff = New-Object System.Security.AccessControl.FileSystemAuditRule("Everyone", "ReadData, WriteData, ExecuteFile, Delete", "ContainerInherit, ObjectInherit", "None", "Success, Failure")

    $aclStaff.SetAuditRule($auditRuleStaff)

    Set-Acl "C:\Files\StaffData" $aclStaff

    # StudentData Folder
    $aclStudent = Get-Acl "C:\Files\StudentData"

    $auditRuleStudent = New-Object System.Security.AccessControl.FileSystemAuditRule("Everyone", "ReadData, WriteData, ExecuteFile, Delete", "ContainerInherit, ObjectInherit", "None", "Success, Failure")

    $aclStudent.SetAuditRule($auditRuleStudent)

    Set-Acl "C:\Files\StudentData" $aclStudent

}