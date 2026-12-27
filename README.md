
```markdown
# Firewall Orphan Cleaner

![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?logo=windows)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell)
![Language](https://img.shields.io/badge/Language-English%20%7C%20العربية-success)
![License](https://img.shields.io/badge/License-MIT-blue)

A simple Windows GUI tool that checks **Windows Defender Firewall** for leftover rules belonging to programs you've already uninstalled or deleted. It lets you look through them, back up your firewall settings first, export the list, and clean up what you don't need.

[العربية](#-منظف-قواعد-الجدار-الناري-اليتيمة) | [English](#-what-it-does)

---

## What it does

- **Fast scanning:** Pulls firewall rules and app filters in bulk with a progress counter, so the window stays responsive instead of freezing.
- **Arabic & English UI:** Automatically matches your Windows language when launched, and you can switch languages inside the app anytime.
- **Search & filter:** Filter results on the fly by program name or file path.
- **External drive warning:** Flags rules pointing to disconnected drives (`Disconnected Drive!`) in orange so you don't wipe out rules for apps living on an unplugged USB or external HDD.
- **Backup & restore (`.wfw`):** Export your full Windows Firewall configuration before touching anything, and restore it in one click if needed.
- **Export to CSV:** Save the detected rules to a `.csv` file if you want to check them later.
- **Right-click menu:** Copy the missing file path, open its parent folder in Explorer, or look up the rule name on Google.
- **Clean installer:** Built with **Inno Setup** using a fixed `AppId`, so newer versions install cleanly over the old one without leaving background services running.

## Quick FAQ

**Why are these rules still in Windows Firewall?**
Usually because of an incomplete uninstaller, portable apps, or games that don't clean up after themselves. It also happens if you delete a program folder directly (`Shift + Delete`) instead of uninstalling it. If an app is on an external drive that's currently unplugged, it will temporarily show up here too.

**Do I actually have to delete them?**
No, it's completely optional. Leftover rules don't slow down Windows or mess with your internet connection. Removing them just keeps `wf.msc` tidy, avoids rare conflicts when reinstalling software, and closes the tiny chance that another executable ends up using the same path as an old `Allow` rule. Just grab a `.wfw` backup first and leave `Disconnected Drive!` entries alone.

**Will the rules come back if I reinstall a program or game?**
In most cases, yes. Standard installers (and launchers like Steam or Epic) recreate their rules during setup, or Windows asks you to *"Allow access"* the first time you run the app. The only exception is any custom rule you created manually (like a manual `Block` rule)—you'd need to re-add that yourself in `wf.msc`.

## Download & Run

1. Grab **`FirewallOrphanCleaner-Setup.exe`** from the [**Releases**](../../releases) page.
2. Run the installer and follow the steps.
3. Open **Firewall Orphan Cleaner** from the Start Menu or Desktop shortcut (it needs Administrator rights to read/modify firewall rules).

### Running from source (no install)
If you'd rather just run the PowerShell script directly:
1. Download `FirewallOrphanCleaner-GUI.ps1`.
2. Open **PowerShell as Administrator** in the same folder and run:
   ```powershell
   .\FirewallOrphanCleaner-GUI.ps1

```

## Building it yourself

If you want to compile the `.exe` and setup file from source:

```powershell
# 1. Install ps2exe (if you don't have it yet)
Install-Module -Name ps2exe -Scope AllUsers -Force

# 2. Compile the script to an exe
Invoke-ps2exe .\FirewallOrphanCleaner-GUI.ps1 .\FirewallOrphanCleaner.exe -noConsole -requireAdmin

```

Then open **`installer.iss`** in **Inno Setup** and press **`Ctrl + F9`** to generate `Output\FirewallOrphanCleaner-Setup.exe`.

## Note on safety

* Always hit **Backup Rules** first to save a `.wfw` file before deleting anything.
* Rules marked `Disconnected Drive!` belong to drives that aren't currently plugged in—plug them back in before deciding to remove them.

## License

MIT License — see [LICENSE](https://www.google.com/search?q=LICENSE) for details.

---

# منظّف قواعد الجدار الناري اليتيمة

أداة بسيطة لويندوز بواجهة رسومية، تفحص **جدار حماية ويندوز (Windows Defender Firewall)** وتطلع لك القواعد المتبقية من برامج أو ألعاب حذفتها من جهازك. تقدر تراجعها على راحتك، تاخذ نسخة احتياطية لإعدادات الجدار الناري قبل التعديل، تصدّر القائمة، وتحذف اللي ما تحتاجه.

## وش تسوي الأداة؟

* **فحص سريع بدون تعليق:** تجيب القواعد والفلاتر دفعة واحدة مع عدّاد تقدّم، عشان الواجهة تظل سريعة وما تجمّد.
* **عربي وإنجليزي:** تختار لغة النظام تلقائياً أول ما تفتحها، وتقدر تبدّل بين اللغتين من داخل البرنامج في أي وقت.
* **بحث وفلترة مباشرة:** تصفية النتائج فوراً حسب اسم البرنامج أو مسار الملف.
* **تنبيه للأقراص المفصولة:** تميّز القواعد الموجودة على أقراص خارجية أو فلاشات مو متصلة حالياً (`قرص غير متصل!`) باللون البرتقالي عشان ما تحذفها بالغلط.
* **نسخ احتياطي واستعادة (`.wfw`):** احفظ نسخة كاملة من قواعد الجدار الناري قبل ما تعدّل أي شيء، ورجّعها بضغطة زر لو احتجت.
* **تصدير إلى CSV:** حفظ القائمة في ملف `.csv` لمراجعتها لاحقاً.
* **قائمة كليك يمين:** نسخ مسار البرنامج، فتح المجلد تبعه، أو البحث عن اسم القاعدة في قوقل مباشرة.
* **مثبّت نظيف وتحديث سهل:** مبني بـ **Inno Setup** ويدعم التحديث فوق النسخة القديمة تلقائياً بدون خدمات تشتغل في الخلفية.

## أسئلة سريعة

**ليش أصلاً تبقى هذي القواعد في الجدار الناري؟**
غالباً لأن بعض البرامج والألعاب (أو البرامج المحمولة) ما تنظّف قواعدها لما تسوي لها إزالة تثبيت، أو لأنك حذفت مجلد البرنامج يدوياً بـ `Shift + Delete`. وتطلع كمان مؤقتاً لو كان البرنامج مثبت على هاردسك خارجي مفصول عن الجهاز حالياً.

**هل لازم أحذفها؟**
لا، الموضوع اختياري تماماً. بقاء هذي القواعد ما يبطئ ويندوز ولا يأثر على النت. الفكرة من حذفها هي بس ترتيب قائمة `wf.msc` وتفادي أي تعارض لو رجعت تثبّت نفس البرنامج، وتقفيل احتمال بسيط إن برنامج ثاني ياخذ نفس المسار القديم ويستفيد من قاعدة `Allow` جاهزة. أهم شيء تاخذ نسخة `.wfw` احتياطية قبل الحذف وتنتبه لقواعد `قرص غير متصل!`.

**لو رجعت أثبّت برنامج أو لعبة، ترجع قواعدها؟**
في أغلب الحالات نعم. معالجات التثبيت العادية (مثل Steam وEpic Games) ترجّع تضيف القواعد بنفسها، أو ويندوز يطلع لك نافذة السماح المعتادة (*Allow access*) أول ما تشغّل البرنامج. الاستثناء الوحيد هو القواعد اللي إنت سويتها بنفسك يدوياً (مثل قواعد الحظر `Block`)، فهذي تحتاج ترجع تضيفها يدوياً من `wf.msc`.

## التحميل والتشغيل

1. روح لصفحة [suspicious link removed] وحمّل ملف **`FirewallOrphanCleaner-Setup.exe`**.
2. شغّل المثبّت واتبع الخطوات المعتادة.
3. افتح **Firewall Orphan Cleaner** من قائمة ابدأ أو سطح المكتب *(يحتاج تشغيل كمسؤول عشان يقدر يقرأ ويعدّل القواعد)*.

## ملاحظة أمان

* اضغط **نسخة احتياطية (Backup Rules)** دايماً قبل ما تحذف أي قاعدة.
* القواعد المكتوب عليها **قرص غير متصل!** تخص برامج على أقراص خارجية مفصولة حالياً، فتأكد إنك توصل القرص قبل ما تقرر تحذفها.

