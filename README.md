إليك ملف **`README.md`** كاملاً ومحدّثاً بعد إضافة سؤال (**هل تعود القواعد عند إعادة تثبيت البرنامج أو اللعبة؟**) باللغتين **الإنجليزية والعربية**:

```markdown
# Firewall Orphan Cleaner 🛡️

![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?logo=windows)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell)
![Language](https://img.shields.io/badge/Language-English%20%7C%20العربية-success)
![License](https://img.shields.io/badge/License-MIT-blue)

A lightweight, open-source Windows GUI utility that scans **Windows Defender Firewall** for orphaned rules belonging to uninstalled or deleted programs and lets you safely review, back up, export, and remove them.

[العربية](#-منظف-قواعد-الجدار-الناري-اليتيمة) | [English](#-features)

---

## ✨ Features

* **Fast, Responsive Scanning:** Fetches firewall rules and application filters in bulk with live progress updates so the interface never freezes.
* **Bilingual Interface (Auto-Detected):** Instant switching between **English** and **العربية** inside the GUI, automatically matching your Windows display language on launch.
* **Instant Search & Filter:** Filter detected rules in real time by program display name or file path.
* **Disconnected Drive Protection:** Highlights rules located on currently disconnected external drives (`Disconnected Drive!`) in orange so you don't accidentally delete valid rules.
* **Backup & Restore (`.wfw`):** Export your entire Windows Firewall policy before making changes and restore it anytime with one click.
* **Export to CSV:** Save the list of orphaned rules to a `.csv` file for auditing or later review.
* **Right-Click Context Menu:** Quickly copy the missing program path, open its parent folder in File Explorer, or search the rule name on Google.
* **Clean Installer & In-Place Updates:** Packaged with **Inno Setup** using a persistent `AppId` for seamless updates without leaving background services or system clutter.

## ❓ Why Do Orphaned Rules Remain? (FAQ)

* **Why they remain:**
  * **Incomplete uninstallers:** Some programs, portable apps, games, or manually created rules are not cleaned up from Windows Firewall when uninstalled.
  * **Manual deletion:** Deleting a program folder directly (`Shift + Delete`) instead of running its uninstaller leaves the firewall rule pointing to a missing file.
  * **Disconnected drives:** Programs installed on an unplugged USB or external drive temporarily appear as missing until the drive is reconnected.
* **Why remove them:**
  * Keeps your Windows Firewall rule list (`wf.msc`) clean and easy to audit.
  * Reduces potential security risk where a leftover `Allow` rule for a deleted app could be abused by another executable placed at the same path later.
  * Prevents conflicts when reinstalling the same program or a newer version.
* **Is removing them optional?**
  * **Yes, completely optional and normal.** Orphaned rules do **not** slow down Windows or break your internet connection. Cleaning them is simply good routine maintenance and security hygiene—just remember to take a `.wfw` backup first and avoid deleting rules marked as `Disconnected Drive!`.
* **Will rules come back if I reinstall a program or game?**
  * **Yes, in most cases.** Standard installers (Steam, Epic Games, desktop setups) recreate their firewall rules during installation. If not, Windows prompts you with the standard *"Allow access"* dialog on first launch. The only exception is a **custom rule you created manually** (such as a manual `Block` rule), which would need to be re-added manually in `wf.msc`.

## 📥 Download & Installation

1. Go to the [**Releases**](../../releases) page and download **`FirewallOrphanCleaner-Setup.exe`**.
2. Run the installer and follow the setup wizard.
3. Launch **Firewall Orphan Cleaner** from the Start Menu or Desktop shortcut (requires Administrator privileges).

### Run from Source (Portable)
If you prefer running the open-source script directly without installing:
1. Download `FirewallOrphanCleaner-GUI.ps1`.
2. Open **PowerShell as Administrator** inside the folder and run:
   ```powershell
   .\FirewallOrphanCleaner-GUI.ps1

```

## 🛠️ Build from Source

To compile the `.exe` and installer yourself:

```powershell
# 1. Install ps2exe (if not already installed)
Install-Module -Name ps2exe -Scope AllUsers -Force

# 2. Build the executable
Invoke-ps2exe .\FirewallOrphanCleaner-GUI.ps1 .\FirewallOrphanCleaner.exe -noConsole -requireAdmin

```

Then open **`installer.iss`** in **Inno Setup** and press **`Ctrl + F9`** to generate `Output\FirewallOrphanCleaner-Setup.exe`.

## ⚠️ Safety Note

* Always click **Backup Rules** to save a `.wfw` backup before deleting firewall rules.
* Rules pointing to `Disconnected Drive!` belong to drives not currently plugged into your PC—reconnect those drives before deleting them.

## 📄 License

This project is licensed under the [MIT License](https://www.google.com/search?q=LICENSE).

---

# 🛡️ منظّف قواعد الجدار الناري اليتيمة

أداة مفتوحة المصدر وخفيفة لويندوز بواجهة رسومية تقوم بفحص **جدار حماية ويندوز (Windows Defender Firewall)** لاكتشاف القواعد اليتيمة التابعة لبرامج محذوفة أو غير موجودة، وتتيح لك مراجعتها وأخذ نسخة احتياطية منها وحذفها بأمان.

## ✨ المميزات

* **فحص سريع بدون تجمّد:** يجلب القواعد والفلاتر دفعة واحدة مع عدّاد تقدّم لحظي لإبقاء الواجهة سريعة الاستجابة.
* **دعم اللغتين العربية والإنجليزية:** يكتشف لغة النظام تلقائياً مع إمكانية التبديل الفوري بين **العربية** و**English** من داخل البرنامج.
* **بحث وفلترة فورية:** تصفية النتائج مباشرة حسب اسم البرنامج أو مساره.
* **تنبيه الأقراص غير المتصلة:** يميّز القواعد الموجودة على أقراص خارجية غير متصلة حالياً (`قرص غير متصل!`) باللون البرتقالي لحمايتك من حذفها بالخطأ.
* **نسخ احتياطي واستعادة (`.wfw`):** احفظ نسخة كاملة من إعدادات الجدار الناري قبل الحذف واستعدها في أي وقت.
* **تصدير إلى CSV:** حفظ قائمة القواعد المكتشفة في ملف `.csv` لمراجعتها لاحقاً.
* **قائمة يمنى سريعة:** نسخ مسار البرنامج، فتح المجلد الرئيسي، أو البحث عن اسم القاعدة في Google.
* **مثبّت رسمي وتحديثات سلسة:** معالج تثبيت نظيف عبر **Inno Setup** يدعم التحديث فوق النسخة السابقة تلقائياً دون ترك خدمات في الخلفية.

## ❓ لماذا تبقى القواعد اليتيمة؟ (الأسئلة الشائعة)

* **سبب بقائها:**
* **نقص في أداة إلغاء التثبيت:** بعض البرامج أو الألعاب أو الأدوات المحمولة لا تحذف قواعد الجدار الناري التي أنشأتها عند إزالتها.
* **الحذف اليدوي:** حذف مجلد برنامج مباشرة (`Shift + Delete`) دون استخدام معالج إلغاء التثبيت يترك القاعدة مسجّلة لمسار لم يعد موجوداً.
* **الأقراص الخارجية المفصولة:** البرامج المثبّتة على فلاشة أو قرص خارجي غير متصل حالياً تظهر مؤقتاً كمسارات مفقودة حتى يُعاد توصيل القرص.


* **سبب حذفها:**
* تنظيف وتنظيم قائمة قواعد الجدار الناري (`wf.msc`) وتسهيل مراجعتها.
* تقليل المخاطر الأمنية المحتملة (مثل استغلال قاعدة `Allow` قديمة لبرنامج محذوف من قِبل برنامج ضار يوضع لاحقاً في نفس المسار).
* منع التداخل أو التعارض عند إعادة تثبيت نفس البرنامج أو إصدار أحدث منه.


* **هل حذفها اختياري أم ضروري؟**
* **هي اختيارية وعادية تماماً.** بقاء القواعد اليتيمة **لا يبطئ جهازك** ولا يسبب أعطالاً في النظام أو الإنترنت، وإنما يُعد تنظيفها إجراء صيانة ونظافة أمنية يُنصح به بين فترة وأخرى (مع أخذ نسخة احتياطية `.wfw` وتجنّب حذف قواعد الأقراص غير المتصلة).


* **هل تعود القواعد عند إعادة تثبيت البرنامج أو اللعبة؟**
* **نعم، في معظم الحالات.** تقوم معالجات التثبيت (مثل Steam وEpic Games والبرامج العادية) بإنشاء القواعد تلقائياً عند التثبيت، أو يظهر لك تنبيه ويندوز المعتاد عند أول تشغيل للضغط على **السماح بالوصول (Allow access)**. الاستثناء الوحيد هو القواعد التي **أنشأتها يدوياً** (مثل قواعد المنع `Block`)، فهذه يجب إعادة إنشائها يدوياً في `wf.msc`.



## 📥 التحميل والتثبيت

1. انتقل إلى صفحة [suspicious link removed] وحمّل ملف **`FirewallOrphanCleaner-Setup.exe`**.
2. شغّل ملف التثبيت واتبع الخطوات المعتادة.
3. افتح **Firewall Orphan Cleaner** من قائمة ابدأ أو سطح المكتب *(يتطلب صلاحيات المسؤول)*.

## ⚠️ تنبيه أمان

* يُنصح دائماً بالضغط على **نسخة احتياطية (Backup Rules)** قبل حذف أي قاعدة.
* انتبه للقواعد المعلّمة بـ **قرص غير متصل!** لأنها قد تخص برامج مثبتة على قرص خارجي مفصول حالياً.

```

يمكنك استبدال محتوى ملف **`README.md`** وحفظه بترميز **UTF-8** ثم رفعه إلى مستودع GitHub.

<ElicitationsGroup message="الخطوة التالية لإكمال المستودع ونشره:">
  <Elicitation label="كتابة ملف LICENSE (MIT)" query="أعطني نص ملف LICENSE برخصة MIT جاهزاً لرفعه مع مشروع Firewall-Orphan-Cleaner"/>
  <Elicitation label="الرفع عبر أوامر Git" query="أعطني أوامر Git بالترتيب لرفع مجلد Firewall-Orphan-Cleaner إلى مستودع جديد على GitHub"/>
  <Elicitation label="إضافة ملف .gitignore" query="أعطني محتوى ملف .gitignore مناسب لمشروع Firewall-Orphan-Cleaner على GitHub"/>
</ElicitationsGroup>

```