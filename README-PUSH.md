# 🔐 كيفية رفع Firewall Orphan Cleaner v1.1.0 إلى GitHub

## 📋 المتطلبات

- جهاز Windows 10/11
- PowerShell 5.1+ أو PowerShell 7+
- اتصال إنترنت

---

## 🚀 الطريقة السريعة: الرفع اليدوي عبر المتصفح (موصى به)

### الخطوة 1: افتح المتصفح

افتح أي متصفح (Chrome, Edge, Firefox) واذهب إلى:
```
https://github.com/mohamed512/Firewall-Orphan-Cleaner/releases/new
```

### الخطوة 2: أنشئ Release جديد

املأ الحقول التالية:

**Tag version:**
```
v1.1.0
```

**Title:**
```
Firewall Orphan Cleaner v1.1.0 - High-DPI & RTL Support
```

**Description:**
انسخ المحتوى من ملف `RELEASE-BRIEF.md` أو `RELEASE-NOTES.md`

### الخطوة 3: ارفع الملفات

اضغط "Choose files" وارفع الملفات التالية:

#### 🔥 الملفات الأساسية (ضرورية):
- ✅ `FirewallOrphanCleaner.exe` (51.5 KB) - الملف التنفيذي
- ✅ `FirewallOrphanCleaner-GUI.ps1` (18.7 KB) - الكود المصدر

#### 📚 ملفات التوثيق (مستحسنة):
- ✅ `CHANGELOG.md` (8.1 KB) - سجل التغييرات
- ✅ `CHECKSUMS.md` (0.5 KB) - روابط التحقق من الأمان
- ✅ `README.md` (8.8 KB) - دليل الاستخدام السريع
- ✅ `USER-GUIDE.md` (12.6 KB) - دليل المستخدم الشامل
- ✅ `TROUBLESHOOTING.md` (12.3 KB) - حل المشاكل
- ✅ `RELEASE-NOTES.md` (6.7 KB) - ملاحظات الإصدار التفصيلية
- ✅ `PUSH_INSTRUCTIONS.md` (3.2 KB) - تعليمات الرفع
- ✅ `README-FULL.md` (7.8 KB) - README شامل
- ✅ `RELEASE-BRIEF.md` (2.0 KB) - ملخص الإصدار

### الخطوة 4: النشر

اضغط **"Publish release"**

✅ **تم! راجع الصفحة:** https://github.com/mohamed512/Firewall-Orphan-Cleaner/releases

---

## ⚙️ الطريقة التلقائية: باستخدام GitHub CLI

### الخطوة 1: تثبيت GitHub CLI

#### خيار أ - استخدام ملف الإعداد (الأسهل):

1. انسخ ملف `INSTALL_GITHUB_CLI.bat` من مجلد المشروع
2. على جهاز Windows، انقر نقراً مزدوجاً على الملف
3. اتبع تعليمات التثبيت
4. أعد تشغيل PowerShell عند الطلب

#### خيار ب - تثبيت يدوي:

1. افتح المتصفح واذهب إلى: https://github.com/cli/cli#installation
2. حمل ملف الإعداد `GitHubCLI-setup.exe`
3. شغّل الملف واتبع التعليمات
4. تأكد من إضافة GitHub CLI إلى PATH

### الخطوة 2: تسجيل الدخول إلى GitHub

افتح PowerShell جديد وشغّل:

```powershell
gh auth login
```

اختر واحدة من هذه الخيارات:
- **Continue with browser** (موصى به للمبتدئين)
- **Login with a token, key, or password** (إذا كان لديك PAT)

اتبع التعليمات لتسجيل الدخول.

### الخطوة 3: التحقق من التثبيت

```powershell
gh --version
```

يجب أن ترى إصدار GitHub CLI.

### الخطوة 4: الانتقال إلى مجلد المشروع

```powershell
cd "X:\Firewall-Orphan-Cleaner"
```

### الخطوة 5: تشغيل السكريبت التلقائي

```powershell
.\PushToGitHub.ps1
```

السكريبت سيقوم تلقائياً بـ:
- ✅ إضافة جميع التغييرات
- ✅ إنشاء Commit
- ✅ الرفع إلى `main` branch
- ✅ رفع التاج `v1.1.0`

### الخطوة 6: التحقق من النجاح

```powershell
git log --oneline -3
git tag -l
```

---

## 📝 ملخص الملفات المطلوبة للرفع

| الملف | الحجم | الوصف |
|-------|-------|-------|
| FirewallOrphanCleaner.exe | 51.5 KB | الملف التنفيذي الرئيسي |
| FirewallOrphanCleaner-GUI.ps1 | 18.7 KB | الكود المصدر مع التحسينات |
| CHANGELOG.md | 8.1 KB | سجل التغييرات التفصيلي |
| CHECKSUMS.md | 0.5 KB | روابط SHA256 للتحقق من الأمان |
| README.md | 8.8 KB | دليل الاستخدام السريع |
| USER-GUIDE.md | 12.6 KB | دليل المستخدم الشامل بالعربية والإنجليزية |
| TROUBLESHOOTING.md | 12.3 KB | حل المشاكل الشائعة |
| RELEASE-NOTES.md | 6.7 KB | ملاحظات الإصدار التفصيلية |
| PUSH_INSTRUCTIONS.md | 3.2 KB | تعليمات الرفع |
| README-FULL.md | 7.8 KB | README شامل ومفصل |
| RELEASE-BRIEF.md | 2.0 KB | ملخص الإصدار المختصر |

**الإجمالي:** 11 ملف + المثبت (إن وجد)

---

## ⚠️ ملاحظات مهمة

### قبل الرفع:
- ✅ تأكد من وجود صلاحيات `push` في المستودع
- ✅ تحقق من أنك متصّل بشبكة مستقرة
- ✅ احتفظ بنسخة احتياطية من الملفات المحلية

### أثناء الرفع:
- ⏱️ قد يستغرق 1-5 دقائق حسب سرعة الإنترنت
- 🔄 إذا فشل، جرب مرة أخرى أو استخدم الطريقة اليدوية

### بعد الرفع:
- 🔍 راجع صفحة releases للتأكد
- 📥 قم بتحميل الملف المختبر لاختباره

---

## 🆘 استكشاف الأخطاء

### المشكلة: "gh: command not found"
**الحل:** 
- تأكد من تثبيت GitHub CLI
- أعد تشغيل PowerShell
- تحقق من PATH: `echo $env:PATH`

### المشكلة: "Authentication failed"
**الحل:**
- شغّل `gh auth logout` أولاً
- ثم شغّل `gh auth login` مرة أخرى
- تحقق من اتصال الإنترنت

### المشكلة: "Permission denied"
**الحل:**
- تأكد من تسجيل الدخول إلى GitHub Desktop أو المتصفح
- تحقق من صلاحيات الـ repository
- جرب استخدام Token شخصي (PAT)

---

## 📞 الدعم

إذا واجهت أي مشاكل:
1. راجع ملف `TROUBLESHOOTING.md` في المشروع
2. افتح Issue جديد: https://github.com/mohamed512/Firewall-Orphan-Cleaner/issues

---

**آخر تحديث:** 27 ديسمبر 2026  
**الإصدار:** v1.1.0