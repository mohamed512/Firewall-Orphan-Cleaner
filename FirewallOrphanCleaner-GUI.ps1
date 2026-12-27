#Requires -RunAsAdministrator
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

# --- 1. قاموس اللغات (عربي / إنجليزي) ---
$strings = @{
    "EN" = @{
        Title            = "Firewall Orphan Cleaner"
        StatusReady      = "Click 'Scan Firewall' to detect rules for deleted programs."
        StatusScanning   = "Scanning Windows Firewall rules... please wait."
        StatusNone       = "Great! No orphaned firewall rules were found."
        StatusFound      = "Found {0} orphaned rule(s). Showing: {1}."
        StatusDeleted    = "Deleted {0} rule(s) successfully. Remaining: {1}."
        StatusDelFailed  = "Deleted {0} rule(s), failed {1}. Remaining: {2}."
        SearchLabel      = "Search / Filter:"
        ColName          = "Display Name"
        ColDir           = "Direction"
        ColAction        = "Action"
        ColStatus        = "Drive Status"
        ColPath          = "Missing Program Path"
        DriveOK          = "Connected"
        DriveMissing     = "Disconnected Drive!"
        BtnScan          = "Scan Firewall"
        BtnSelectAll     = "Select / Deselect All"
        BtnExport        = "Export CSV"
        BtnRestore       = "Restore Backup"
        BtnBackup        = "Backup Rules"
        BtnDelete        = "Delete Selected"
        CtxCopyPath      = "Copy Program Path"
        CtxOpenFolder    = "Open Parent Folder"
        CtxGoogle        = "Search Rule on Google"
        MsgBackupOK      = "Backup saved successfully to:`n{0}"
        MsgRestoreOK     = "Firewall rules restored successfully from:`n{0}"
        MsgRestoreConf   = "Are you sure you want to restore firewall rules from:`n{0}?`nThis will overwrite current firewall policies."
        MsgExportOK      = "Results exported successfully to:`n{0}"
        MsgNoFolder      = "The parent folder does not exist on this PC."
        MsgBackupTitle   = "Success"
        MsgNoSel         = "Please select at least one rule before deleting."
        MsgWarnTitle     = "Warning"
        MsgConfirm       = "Are you sure you want to delete {0} selected firewall rule(s)?`n(Taking a backup first is recommended)"
        MsgConfirmTtl    = "Confirm Deletion"
    }
    "AR" = @{
        Title            = "منظّف قواعد الجدار الناري اليتيمة"
        StatusReady      = "اضغط على 'فحص الجدار الناري' لاكتشاف قواعد البرامج المحذوفة."
        StatusScanning   = "جارٍ فحص قواعد جدار الحماية... يرجى الانتظار."
        StatusNone       = "ممتاز! لا توجد أي قواعد يتيمة لبرامج محذوفة."
        StatusFound      = "تم العثور على {0} قاعدة يتيمة. المعروض حالياً: {1}."
        StatusDeleted    = "تم حذف {0} قاعدة بنجاح. المتبقي في القائمة: {1}."
        StatusDelFailed  = "تم حذف {0} قاعدة بنجاح، وفشل حذف {1}. المتبقي في القائمة: {2}."
        SearchLabel      = "بحث / فلترة:"
        ColName          = "الاسم (DisplayName)"
        ColDir           = "الاتجاه"
        ColAction        = "الإجراء"
        ColStatus        = "حالة القرص"
        ColPath          = "مسار البرنامج المفقود (Program)"
        DriveOK          = "متصل"
        DriveMissing     = "قرص غير متصل!"
        BtnScan          = "فحص الجدار الناري"
        BtnSelectAll     = "تحديد / إلغاء الكل"
        BtnExport        = "تصدير CSV"
        BtnRestore       = "استعادة نسخة"
        BtnBackup        = "نسخة احتياطية"
        BtnDelete        = "حذف المحدد"
        CtxCopyPath      = "نسخ المسار"
        CtxOpenFolder    = "فتح المجلد"
        CtxGoogle        = "البحث في Google"
        MsgBackupOK      = "تم حفظ النسخة الاحتياطية بنجاح في:`n{0}"
        MsgRestoreOK     = "تمت استعادة إعدادات الجدار الناري بنجاح من:`n{0}"
        MsgRestoreConf   = "هل أنت متأكد من استعادة القواعد من:`n{0}؟`nسيتم استبدال الإعدادات الحالية للجدار الناري."
        MsgExportOK      = "تم تصدير النتائج بنجاح إلى:`n{0}"
        MsgNoFolder      = "المجلد الرئيسي غير موجود على الجهاز."
        MsgBackupTitle   = "نجاح"
        MsgNoSel         = "يرجى تحديد قاعدة واحدة على الأقل قبل الحذف."
        MsgWarnTitle     = "تنبيه"
        MsgConfirm       = "هل أنت متأكد من حذف {0} قاعدة محددة من جدار الحماية؟`n(يُنصح بأخذ نسخة احتياطية أولاً)"
        MsgConfirmTtl    = "تأكيد الحذف"
    }
}

$currentLang = if ((Get-Culture).TwoLetterISOLanguageName -eq "ar") { "AR" } else { "EN" }
$state = "Ready"
$lastCount = 0
$lastDeleted = 0
$lastFailed = 0
$allOrphans = New-Object System.Collections.Generic.List[PSObject]

# --- 2. إعداد النافذة الرئيسية ---
$form = New-Object System.Windows.Forms.Form
$form.Size = New-Object System.Drawing.Size(1020, 610)
$form.StartPosition = "CenterScreen"
$form.MinimumSize = New-Object System.Drawing.Size(860, 460)
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)

# شريط الحالة العلوي
$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Location = New-Object System.Drawing.Point(15, 14)
$lblStatus.Size = New-Object System.Drawing.Size(830, 24)
$lblStatus.Anchor = "Top, Left, Right"
$form.Controls.Add($lblStatus)

# قائمة اختيار اللغة
$cmbLang = New-Object System.Windows.Forms.ComboBox
$cmbLang.Location = New-Object System.Drawing.Point(870, 11)
$cmbLang.Size = New-Object System.Drawing.Size(115, 25)
$cmbLang.DropDownStyle = "DropDownList"
$cmbLang.Anchor = "Top, Right"
[void]$cmbLang.Items.Add("English")
[void]$cmbLang.Items.Add("العربية")
$cmbLang.SelectedIndex = if ($currentLang -eq "AR") { 1 } else { 0 }
$form.Controls.Add($cmbLang)

# شريط البحث والفلترة
$lblSearch = New-Object System.Windows.Forms.Label
$lblSearch.Location = New-Object System.Drawing.Point(15, 45)
$lblSearch.Size = New-Object System.Drawing.Size(105, 24)
$lblSearch.Anchor = "Top, Left"
$form.Controls.Add($lblSearch)

$txtSearch = New-Object System.Windows.Forms.TextBox
$txtSearch.Location = New-Object System.Drawing.Point(125, 42)
$txtSearch.Size = New-Object System.Drawing.Size(860, 25)
$txtSearch.Anchor = "Top, Left, Right"
$form.Controls.Add($txtSearch)

# --- 3. جدول عرض القواعد ---
$listView = New-Object System.Windows.Forms.ListView
$listView.Location = New-Object System.Drawing.Point(15, 76)
$listView.Size = New-Object System.Drawing.Size(970, 425)
$listView.View = "Details"
$listView.CheckBoxes = $true
$listView.FullRowSelect = $true
$listView.GridLines = $true
$listView.Anchor = "Top, Bottom, Left, Right"

[void]$listView.Columns.Add("", 210)
[void]$listView.Columns.Add("", 80)
[void]$listView.Columns.Add("", 70)
[void]$listView.Columns.Add("", 120)
[void]$listView.Columns.Add("", 455)
$form.Controls.Add($listView)

# القائمة اليمنى (Context Menu)
$contextMenu = New-Object System.Windows.Forms.ContextMenuStrip
$mnuCopyPath = $contextMenu.Items.Add("")
$mnuOpenFolder = $contextMenu.Items.Add("")
$mnuGoogle = $contextMenu.Items.Add("")
$listView.ContextMenuStrip = $contextMenu

# --- 4. الأزرار السفلية ---
$btnScan = New-Object System.Windows.Forms.Button
$btnScan.Location = New-Object System.Drawing.Point(15, 515)
$btnScan.Size = New-Object System.Drawing.Size(135, 36)
$btnScan.Anchor = "Bottom, Left"
$btnScan.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$btnScan.ForeColor = [System.Drawing.Color]::White
$btnScan.FlatStyle = "Flat"
$form.Controls.Add($btnScan)

$btnSelectAll = New-Object System.Windows.Forms.Button
$btnSelectAll.Location = New-Object System.Drawing.Point(160, 515)
$btnSelectAll.Size = New-Object System.Drawing.Size(140, 36)
$btnSelectAll.Anchor = "Bottom, Left"
$btnSelectAll.Enabled = $false
$form.Controls.Add($btnSelectAll)

$btnExport = New-Object System.Windows.Forms.Button
$btnExport.Location = New-Object System.Drawing.Point(310, 515)
$btnExport.Size = New-Object System.Drawing.Size(110, 36)
$btnExport.Anchor = "Bottom, Left"
$btnExport.Enabled = $false
$form.Controls.Add($btnExport)

$btnRestore = New-Object System.Windows.Forms.Button
$btnRestore.Location = New-Object System.Drawing.Point(565, 515)
$btnRestore.Size = New-Object System.Drawing.Size(130, 36)
$btnRestore.Anchor = "Bottom, Right"
$form.Controls.Add($btnRestore)

$btnBackup = New-Object System.Windows.Forms.Button
$btnBackup.Location = New-Object System.Drawing.Point(705, 515)
$btnBackup.Size = New-Object System.Drawing.Size(130, 36)
$btnBackup.Anchor = "Bottom, Right"
$form.Controls.Add($btnBackup)

$btnDelete = New-Object System.Windows.Forms.Button
$btnDelete.Location = New-Object System.Drawing.Point(845, 515)
$btnDelete.Size = New-Object System.Drawing.Size(140, 36)
$btnDelete.Anchor = "Bottom, Right"
$btnDelete.BackColor = [System.Drawing.Color]::FromArgb(196, 43, 28)
$btnDelete.ForeColor = [System.Drawing.Color]::White
$btnDelete.FlatStyle = "Flat"
$btnDelete.Enabled = $false
$form.Controls.Add($btnDelete)

# --- 5. دوال العرض والفلترة واللغة ---
function Refresh-ListView {
    $t = $strings[$script:currentLang]
    $filter = $txtSearch.Text.Trim().ToLower()
    $listView.BeginUpdate()
    $listView.Items.Clear()

    foreach ($r in $script:allOrphans) {
        if ($filter -eq "" -or $r.DisplayName.ToLower().Contains($filter) -or $r.Program.ToLower().Contains($filter)) {
            $item = New-Object System.Windows.Forms.ListViewItem($r.DisplayName)
            [void]$item.SubItems.Add($r.Direction)
            [void]$item.SubItems.Add($r.Action)
            $driveText = if ($r.DriveExists) { $t.DriveOK } else { $t.DriveMissing }
            [void]$item.SubItems.Add($driveText)
            [void]$item.SubItems.Add($r.Program)
            $item.Tag = $r
            if (-not $r.DriveExists) {
                $item.ForeColor = [System.Drawing.Color]::DarkOrange
            }
            [void]$listView.Items.Add($item)
        }
    }
    $listView.EndUpdate()

    if ($script:state -eq "Found") {
        $lblStatus.Text = ($t.StatusFound -f $script:allOrphans.Count, $listView.Items.Count)
    }
    $hasItems = ($listView.Items.Count -gt 0)
    $btnSelectAll.Enabled = $hasItems
    $btnDelete.Enabled = $hasItems
    $btnExport.Enabled = ($script:allOrphans.Count -gt 0)
}

function Update-Language {
    $t = $strings[$script:currentLang]
    $form.Text = $t.Title
    $lblSearch.Text = $t.SearchLabel
    $listView.Columns[0].Text = $t.ColName
    $listView.Columns[1].Text = $t.ColDir
    $listView.Columns[2].Text = $t.ColAction
    $listView.Columns[3].Text = $t.ColStatus
    $listView.Columns[4].Text = $t.ColPath
    $btnScan.Text = $t.BtnScan
    $btnSelectAll.Text = $t.BtnSelectAll
    $btnExport.Text = $t.BtnExport
    $btnRestore.Text = $t.BtnRestore
    $btnBackup.Text = $t.BtnBackup
    $btnDelete.Text = $t.BtnDelete
    $mnuCopyPath.Text = $t.CtxCopyPath
    $mnuOpenFolder.Text = $t.CtxOpenFolder
    $mnuGoogle.Text = $t.CtxGoogle

    switch ($script:state) {
        "Ready"    { $lblStatus.Text = $t.StatusReady }
        "Scanning" { $lblStatus.Text = $t.StatusScanning }
        "None"     { $lblStatus.Text = $t.StatusNone }
        "Found"    { Refresh-ListView }
        "Deleted"  {
            if ($script:lastFailed -gt 0) {
                $lblStatus.Text = ($t.StatusDelFailed -f $script:lastDeleted, $script:lastFailed, $script:allOrphans.Count)
            } else {
                $lblStatus.Text = ($t.StatusDeleted -f $script:lastDeleted, $script:allOrphans.Count)
            }
        }
    }
}

$cmbLang.Add_SelectedIndexChanged({
    $script:currentLang = if ($cmbLang.SelectedIndex -eq 1) { "AR" } else { "EN" }
    Update-Language
})

$txtSearch.Add_TextChanged({
    if ($script:allOrphans.Count -gt 0) {
        Refresh-ListView
    }
})

Update-Language

# --- 6. برمجة القائمة اليمنى ---
$mnuCopyPath.Add_Click({
    if ($listView.SelectedItems.Count -gt 0) {
        $r = $listView.SelectedItems[0].Tag
        [System.Windows.Forms.Clipboard]::SetText($r.Program)
    }
})

$mnuOpenFolder.Add_Click({
    $t = $strings[$script:currentLang]
    if ($listView.SelectedItems.Count -gt 0) {
        $r = $listView.SelectedItems[0].Tag
        $parent = Split-Path -Path $r.Program -Parent
        if ($parent -and (Test-Path -LiteralPath $parent)) {
            Start-Process explorer.exe -ArgumentList "`"$parent`""
        } else {
            [System.Windows.Forms.MessageBox]::Show($t.MsgNoFolder, $t.MsgWarnTitle, "OK", "Information") | Out-Null
        }
    }
})

$mnuGoogle.Add_Click({
    if ($listView.SelectedItems.Count -gt 0) {
        $r = $listView.SelectedItems[0].Tag
        $q = [System.Uri]::EscapeDataString($r.DisplayName + " windows firewall rule")
        Start-Process "https://www.google.com/search?q=$q"
    }
})

# --- 7. برمجة الأزرار ---
$btnScan.Add_Click({
    $btnScan.Enabled = $false
    $btnDelete.Enabled = $false
    $btnSelectAll.Enabled = $false
    $btnExport.Enabled = $false
    $script:allOrphans.Clear()
    $listView.Items.Clear()
    $script:state = "Scanning"
    Update-Language
    [System.Windows.Forms.Application]::DoEvents()

    # جلب القواعد والفلاتر دفعة واحدة لتسريع الفحص ومنع تجمّد الواجهة
    $rules = Get-NetFirewallRule
    $filters = Get-NetFirewallApplicationFilter
    $filterMap = @{}
    foreach ($f in $filters) {
        if ($f.InstanceID) { $filterMap[$f.InstanceID] = $f.Program }
    }

    $i = 0
    $total = $rules.Count
    foreach ($rule in $rules) {
        $i++
        if ($i % 25 -eq 0) {
            $lblStatus.Text = if ($script:currentLang -eq "AR") {
                "جارٍ الفحص... ($i / $total)"
            } else {
                "Scanning... ($i / $total)"
            }
            [System.Windows.Forms.Application]::DoEvents()
        }

        # البحث السريع في القاموس مع بديل احتياطي مباشر عند اختلاف InstanceID عن Name
        $app = $filterMap[$rule.Name]
        if (-not $app) {
            $app = ($rule | Get-NetFirewallApplicationFilter -ErrorAction SilentlyContinue).Program
        }

        if ($app -and $app -ne "Any" -and $app -ne "System" -and $app -notmatch "WindowsApps" -and $app -notmatch "^%SystemRoot%") {
            $expanded = [System.Environment]::ExpandEnvironmentVariables($app)
            if (-not (Test-Path -LiteralPath $expanded)) {
                $driveRoot = [System.IO.Path]::GetPathRoot($expanded)
                $driveExists = if ($driveRoot) { Test-Path -LiteralPath $driveRoot } else { $true }
                $script:allOrphans.Add([PSCustomObject]@{
                    Name        = $rule.Name
                    DisplayName = $rule.DisplayName
                    Direction   = $rule.Direction.ToString()
                    Action      = $rule.Action.ToString()
                    Program     = $expanded
                    DriveExists = $driveExists
                })
            }
        }
    }

    if ($script:allOrphans.Count -eq 0) {
        $script:state = "None"
        Update-Language
    } else {
        $script:state = "Found"
        Refresh-ListView
    }
    $btnScan.Enabled = $true
})

$script:allSelected = $false
$btnSelectAll.Add_Click({
    $script:allSelected = -not $script:allSelected
    foreach ($item in $listView.Items) {
        $item.Checked = $script:allSelected
    }
})

$btnExport.Add_Click({
    $t = $strings[$script:currentLang]
    $saveDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveDialog.Filter = "CSV File (*.csv)|*.csv"
    $saveDialog.FileName = "OrphanFirewallRules-$(Get-Date -Format 'yyyy-MM-dd').csv"
    if ($saveDialog.ShowDialog() -eq "OK") {
        $script:allOrphans | Export-Csv -Path $saveDialog.FileName -NoTypeInformation -Encoding UTF8
        [System.Windows.Forms.MessageBox]::Show(($t.MsgExportOK -f $saveDialog.FileName), $t.MsgBackupTitle, "OK", "Information") | Out-Null
    }
})

$btnBackup.Add_Click({
    $t = $strings[$script:currentLang]
    $saveDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveDialog.Filter = "Windows Firewall Policy (*.wfw)|*.wfw"
    $saveDialog.FileName = "FirewallBackup-$(Get-Date -Format 'yyyy-MM-dd').wfw"
    if ($saveDialog.ShowDialog() -eq "OK") {
        netsh advfirewall export $saveDialog.FileName | Out-Null
        [System.Windows.Forms.MessageBox]::Show(($t.MsgBackupOK -f $saveDialog.FileName), $t.MsgBackupTitle, "OK", "Information") | Out-Null
    }
})

$btnRestore.Add_Click({
    $t = $strings[$script:currentLang]
    $openDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openDialog.Filter = "Windows Firewall Policy (*.wfw)|*.wfw"
    if ($openDialog.ShowDialog() -eq "OK") {
        $confirm = [System.Windows.Forms.MessageBox]::Show(($t.MsgRestoreConf -f $openDialog.FileName), $t.MsgConfirmTtl, "YesNo", "Warning")
        if ($confirm -eq "Yes") {
            netsh advfirewall import $openDialog.FileName | Out-Null
            [System.Windows.Forms.MessageBox]::Show(($t.MsgRestoreOK -f $openDialog.FileName), $t.MsgBackupTitle, "OK", "Information") | Out-Null
        }
    }
})

$btnDelete.Add_Click({
    $t = $strings[$script:currentLang]
    $checked = @($listView.CheckedItems)
    if ($checked.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show($t.MsgNoSel, $t.MsgWarnTitle, "OK", "Warning") | Out-Null
        return
    }

    $confirm = [System.Windows.Forms.MessageBox]::Show(($t.MsgConfirm -f $checked.Count), $t.MsgConfirmTtl, "YesNo", "Question")
    if ($confirm -eq "Yes") {
        $deleted = 0
        $failed = 0
        foreach ($item in $checked) {
            $r = $item.Tag
            try {
                Remove-NetFirewallRule -Name $r.Name -ErrorAction Stop
                [void]$script:allOrphans.Remove($r)
                $deleted++
            } catch {
                $failed++
            }
        }
        $script:lastDeleted = $deleted
        $script:lastFailed = $failed
        $script:state = "Deleted"
        Refresh-ListView
        Update-Language
    }
})

[void]$form.ShowDialog()