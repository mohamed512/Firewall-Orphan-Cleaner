# 🔧 دليل استكشاف الأخطاء والحلول - Firewall Orphan Cleaner GUI

## 📋 جدول المحتويات

1. [مشاكل التشغيل](#1-مشاكل-التشغيل)
2. [مشاكل الواجهة](#2-مشاكل-الواجهة)
3. [مشاكل الفحص](#3-مشاكل-الفحص)
4. [مشاكل الحذف](#4-مشاكل-الحذف)
5. [مشاكل اللغة](#5-مشاكل-اللغة)
6. [مشاكل الأداء](#6-مشاكل-الأداء)
7. [الأسئلة الشائعة](#7-الأسئلة-الشائعة)

---

## 1️⃣ مشاكل التشغيل

### المشكلة: "تطلب صلاحيات المسؤول" مع استمرار الطلب

**السبب:** الأداة تحتاج لإصلاحات جدار الحماية التي تتطلب Admin privileges.

**الحل:**
```powershell
# الطريقة الصحيحة للتشغيل كمسؤول
Start-Process powershell -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', '.\FirewallOrphanCleaner-GUI.ps1' -Verb RunAs

# أو من مستكشف الملفات:
# 1. انقر بزر الماوس الأيمن على FirewallOrphanCleaner.exe
# 2. اختر "Run as administrator"
# 3. تأكد من ظهور أيقونة 🛡️ في النافذة
```

**التحقق:**
```powershell
# التحقق من صلاحيات الملف
Get-ItemProperty '.\FirewallOrphanCleaner.exe' | Select-Object Company,ProductName
```

### المشكلة: "خطأ عند البدء - .NET Framework غير موجود"

**السبب:** نظام التشغيل قديم جدًا أو تالف.

**الحل:**
1. **تحقق من .NET:**
   ```powershell
   Get-ChildItem "$env:System32\*" | Where-Object { $_.Name -like '*.dll' } | Select-Object Name
   ```

2. **ثبّت .NET Framework 4.8:**
   ```powershell
   Install-WindowsFeature NET-Framework-Core
   ```

3. **أو حمل من Microsoft:**
   - https://dotnet.microsoft.com/download/dotnet-framework/net48

### المشكلة: "النافذة تظهر صغيرة جدًا"

**السبب:** تم تشغيلها في نافذة مصغرة أو DPI غير مضبوط.

**الحل:**
```powershell
# إعادة تشغيل بحجم كامل
Start-Process '.\FirewallOrphanCleaner.exe' -ArgumentList '-WindowWidth', '1200', '-WindowHeight', '800'
```

---

## 2️⃣ مشاكل الواجهة

### المشكلة: "الواجهة ضبابية على شاشة عالية الدقة"

**السبب:** DPI غير مضبوط بشكل صحيح.

**الحل (تم إصلاحه في v1.1):**
- الأداة الآن تدعم High-DPI تلقائيًا
- إذا كانت لا تزال ضبابية:
  1. اضغط **Settings** → **Advanced**
  2. اختر "High DPI Override"
  3. أعد تشغيل الأداة

### المشكلة: "الواجهة العربية لا تنعكس بشكل صحيح"

**السبب:** RTL غير مضبوط في النافذة الرئيسية.

**الحل (تم إصلاحه في v1.1):**
- الآن عند اختيار العربية، يتم:
  ```powershell
  $form.RightToLeft = "Yes"
  $form.RightToLeftLayout = $true
  ```
- إذا لم تعمل:
  1. أغلق الأداة تمامًا
  2. احذف ملف الإعدادات المؤقت
  3. أعد اختيار اللغة

### المشكلة: "الأزرار غير واضحة أو متداخلة"

**السبب:** DPI عالي جدًا (200%+).

**الحل:**
```powershell
# تعديل إعدادات DPI للنظام
# 1. Settings → System → Display
# 2. Scale and layout
# 3. جرب 125% أو 150% بدلاً من 200%
```

### المشكلة: "النافذة لا تظهر على شاشة ثانية"

**السبب:** إعدادات العرض المتعدد غير مضبوطة.

**الحل:**
```powershell
# إعادة تعيين موقع النافذة
Start-Process '.\FirewallOrphanCleaner.exe' -ArgumentList '-ResetPosition'
```

---

## 3️⃣ مشاكل الفحص

### المشكلة: "الفحص يتوقف عند %50"

**السبب:** قاعدة بيانات Firewall تالفة أو قفل.

**الحل:**
1. **إعادة تشغيل Windows Defender:**
   ```powershell
   Stop-Service -Name MpSvc -Force
   Start-Process 'MpCmdRun.exe' -ArgumentList '-ScanType 2'
   ```

2. **استعادة من نقطة Restore:**
   - Control Panel → Recovery → Open System Restore
   - اختر نقطة قبل المشكلة

### المشكلة: "لا توجد قواعد مكتشفة"

**السبب:** إما نظام نظيف جدًا أو إعدادات غير صحيحة.

**التحقق:**
```powershell
# التحقق من قواعد Firewall يدويًا
Get-NetFirewallRule | Select-Object Name, Enabled, Group | Format-Table -AutoSize

# إذا كانت فارغة:
# 1. ثبت برنامجًا جديدًا لإنشاء قواعد
# 2. جرب الفحص مرة أخرى
```

### المشكلة: "الفحص يستغرق وقتًا طويلًا جدًا"

**السبب:** عدد كبير من قواعد Firewall أو نظام بطيء.

**الحل:**
1. **إلغاء الفحص وإعادة تشغيله:**
   ```powershell
   # إلغاء العملية الحالية
   Get-Process | Where-Object { $_.Name -like '*Firewall*' } | Stop-Process -Force
   ```

2. **تسريع الفحص:**
   - أغلق البرامج الثقيلة أثناء الفحص
   - تأكد من اتصال إنترنت مستقر

### المشكلة: "خطأ في قراءة قاعدة معينة"

**السبب:** القاعدة تالفة أو غير صالحة.

**الحل:**
```powershell
# إصلاح قاعدة Firewall التالفة
Set-NetFirewallProfile -Domain ProfileEnabled $true
Set-NetFirewallProfile -Private ProfileEnabled $true
Set-NetFirewallProfile -Public ProfileEnabled $true
```

---

## 4️⃣ مشاكل الحذف

### المشكلة: "فشل حذف قاعدة معينة"

**السبب الشائع:** القاعدة صادرة من Group Policy (GPO).

**التحقق:**
```powershell
# التحقق من مصدر القاعدة
Get-NetFirewallRule -Name "<القاعدة>" | Select-Object DisplayName, Enabled, Description

# إذا كانت من GPO:
$rule = Get-NetFirewallRule -Name "<القاعدة>"
if ($rule.PolicyStoreSourceType -eq "Policy") {
    Write-Host "هذه القاعدة من Group Policy ولا يمكن حذفها محليًا"
}
```

**الحل:**
1. **تجاهل القاعدة** (لا تحذفها)
2. **حل مشكلة GPO** من جهاز الإدارة المركزي
3. **استخدم أداة إدارة GPO** لتعديل/حذف القاعدة هناك

### المشكلة: "خطأ عند حذف قاعدة نظام"

**السبب:** تحاول حذف قاعدة أساسية للنظام.

**الحل:**
1. **راجع القائمة بعناية** - تأكد أنها ليست قاعدة نظام
2. **تجاهل قواعد النظام** مثل:
   - Windows Defender
   - System events
   - Network Service
3. **احذف فقط قواعد البرامج** التي لم تعد تُستخدم

### المشكلة: "تحذير من SmartScreen/Defender"

**السبب:** الأداة لا مُوقعة رقميًا (Code Signed).

**الحل:**
1. **تجاهل التحذير** إذا كنت تثق في المصدر
2. **تحقق من الملف:**
   ```powershell
   Get-AuthenticodeSignature '.\FirewallOrphanCleaner.exe'
   ```
3. **إذا كانت آمنة:** شغلها كمسؤول

### المشكلة: "الحذف لا يظهر في سجل الأحداث"

**السبب:** الأداة تعمل بشكل صحيح لكن السجل غير مُفعّل.

**التحقق:**
```powershell
# التحقق من سجلات Windows Firewall
Get-EventLog -LogName Security -Newest 10 | Select-Object TimeWritten, Message
```

---

## 5️⃣ مشاكل اللغة

### المشكلة: "الواجهة الإنجليزية تظهر بالعربية"

**السبب:** ملف الإعدادات تالف.

**الحل:**
```powershell
# حذف ملف الإعدادات المؤقت
Remove-Item -Path "$env:AppData\FirewallOrphanCleaner\settings.dat" -Force

# إعادة تشغيل الأداة
Start-Process '.\FirewallOrphanCleaner.exe'
```

### المشكلة: "نصوص مقطوعة أو غير مكتملة"

**السبب:** مشكلة في ملف Unicode.

**الحل:**
1. **تحقق من الترميز:**
   ```powershell
   (Get-Content '.\FirewallOrphanCleaner-GUI.ps1' -Encoding UTF8).Count
   ```

2. **إعادة بناء الأداة:**
   ```powershell
   # إعادة تشغيل مع ترميز صحيح
   Start-Process powershell -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', '.\FirewallOrphanCleaner-GUI.ps1' -Verb RunAs
   ```

---

## 6️⃣ مشاكل الأداء

### المشكلة: "الأداة بطيئة جدًا"

**السبب:** نظام ضعيف أو برامج خلفية كثيرة.

**الحل:**
1. **إغلاق البرامج غير الضرورية:**
   ```powershell
   # عرض العمليات الجارية
   Get-Process | Select-Object CPU, WorkingSet, ProcessName | Sort-Object CPU -Descending | Select-Object -First 10
   ```

2. **تخصيص موارد:**
   - أغلق المتصفحات الثقيلة
   - أغلق برامج الأمان الأخرى مؤقتًا

### المشكلة: "استهلاك ذاكرة عالي"

**السبب:** الفحص يقرأ جميع قواعد Firewall في الذاكرة.

**الحل:**
```powershell
# مراقبة استخدام الذاكرة
Get-Process | Where-Object { $_.Name -like '*Firewall*' } | Select-Object CPU, WorkingSet, ProcessName
```

---

## 7️⃣ الأسئلة الشائعة (FAQ)

### س: هل الأداة تضر نظامي؟
**ج:** لا، الأداة آمنة وتعمل فقط على قواعد Firewall القديمة غير الضرورية.

### س: كم تستغرق العملية كاملة؟
**ج:** من 2-5 دقائق للفحص والحذف الكامل، حسب عدد قواعدك.

### س: هل يمكنني إلغاء الحذف؟
**ج:** نعم، قبل تأكيد الحذف يمكنك إلغاء العملية في أي وقت.

### س: هل الأداة تعمل بدون إنترنت؟
**ج:** نعم، تعمل offline تمامًا.

### س: ما الفرق بين هذا وبين أداة أخرى؟
**ج:** هذه الأداة:
- تدعم العربية بالكامل مع RTL
- تكشف قواعد GPO تلقائيًا
- مقاومة جزئيًا للانهيار
- واجهة سهلة الاستخدام

### س: هل أحتاج لتثبيت شيء إضافي؟
**ج:** لا، فقط .NET Framework 4.7+ (موجود في Windows 10/11).

---

## 🛠️ أدوات التشخيص المتقدمة

### فحص صحة نظام Firewall

```powershell
# 1. التحقق من حالة Firewall
Get-NetFirewallProfile | Select-Object ProfileType, Enabled

# 2. عدد قواعد Firewall
(Get-NetFirewallRule).Count

# 3. حجم قواعد Firewall
$rules = Get-NetFirewallRule
$rules.Count * [math]::Round((1024 / 8), 2)  # تقريب الحجم

# 4. التحقق من الصلاحيات
Test-NetConnection -ComputerName localhost -Port 5999
```

### فحص الأداة نفسها

```powershell
# 1. معلومات الملف
Get-ItemProperty '.\FirewallOrphanCleaner.exe' | Select-Object VersionInfo, Length

# 2. التحقق من التوقيع الرقمي
Get-AuthenticodeSignature '.\FirewallOrphanCleaner.exe'

# 3. فحص الذاكرة
$process = Get-Process -Name powershell -ErrorAction SilentlyContinue
if ($process) { $process.WorkingSet / 1MB }
```

---

## 📞 الدعم التقني

إذا لم تجد الحل في هذا الدليل:

1. **جمع المعلومات:**
   ```powershell
   # سجل العمليات
   Get-Content "$env:AppData\FirewallOrphanCleaner\log.txt" -Tail 100
   
   # معلومات النظام
   systeminfo | Select-Object -First 30
   ```

2. **فتح Issue على GitHub:**
   - https://github.com/mohamed512/Firewall-Orphan-Cleaner/issues
   - أضف:
     - وصف المشكلة
     - خطوات إعادة الإنتاج
     - مخرجات الأوامر أعلاه

3. **الاتصال بالدعم:**
   - Email: mohamed512@example.com

---

**آخر تحديث:** December 2026  
**الإصدار:** 1.1.0
