# 🎨 B2C Product Analytics | BI Engineering Project

**Snowflake · dbt · SQL · Data Modeling · Data Quality · Power BI**

---

## 📑 תוכן עניינים

1. סקירת הפרויקט
2. דרישות עסקיות
3. טכנולוגיות וכלים
4. מקורות הנתונים
5. ארכיטקטורת הפתרון
6. מבנה הפרויקט
7. שכבת Bronze
8. שכבת Silver
9. שכבת Gold
10. מדדים עסקיים – Business KPIs
11. איכות נתונים ובדיקות
12. עיבוד מצטבר – Incremental Processing
13. שכבת BI ודשבורד
14. הרצת הפרויקט
15. החלטות הנדסיות ומגבלות
16. שימוש בכלי AI
17. סטטוס הפרויקט

---

## 1. 🎯 סקירת הפרויקט | Project Overview

פרויקט BI Engineering המדמה סביבת נתונים של אפליקציה המבוססת על מודל עסקי של מנויים בתשלום, בעולם ה-B2C.
הפרויקט הוא פרויקט עצמאי המבוסס על נתונים סינתטיים בלבד ואינו משתמש בנתונים פנימיים של חברה מסחרית.

מטרת הפרויקט היא להקים תשתית נתונים מקצה לקצה (End-to-End), החל מקליטת נתוני המקור ועד ליצירת מודלים עסקיים מוכנים לצריכה אנליטית ולהצגה באמצעות כלי BI.

### מטרות מרכזיות

- בניית תהליך ELT באמצעות Snowflake ו-dbt.
- יישום ארכיטקטורת Medallion.
- ניקוי, טיוב וסטנדרטיזציה של נתונים.
- בניית מודל נתונים ממדי.
- הגדרת מדדים עסקיים אחידים.
- יישום מנגנוני Data Quality.
- תמיכה בעיבוד נתונים מצטבר.
- יצירת פתרון מודולרי, מתועד וניתן להרחבה.

הדגש המרכזי בפרויקט הוא איכות הפתרון ההנדסי, תחזוקתיות, אמינות הנתונים ויכולת הרחבה, ולא רק הצגת תובנות עסקיות.

---

## 2. 📋 דרישות עסקיות | Business Requirements

המערכת מדמה אפליקציה המציעה למשתמשים תקופת ניסיון של שבעה ימים, שלאחריה ניתן לעבור למנוי בתשלום.

### כללים עסקיים

- משתמש נחשב ללקוח משלם לאחר ביצוע תשלום ראשוני מתאים.
- ביטול במהלך תקופת הניסיון אינו נחשב לנטישת לקוח משלם.
- ביטול חידוש מנוי אינו בהכרח מסיים באופן מיידי את תקופת הזכאות לשירות.
- משתמשים שחלון ההמרה שלהם טרם הסתיים אינם נכללים במכנה של שיעור ההמרה.
- מדדי שימור ונטישה מחושבים מתוך אוכלוסיית הלקוחות המשלמים בתחילת החודש.
- משתמשים חדשים במהלך החודש אינם נכללים במכנה של מדדי השימור והנטישה באותו חודש.

### מדדים עסקיים

| KPI | תיאור |
|---|---|
| Trial-to-Paid Conversion Rate | שיעור המרה מתקופת ניסיון למנוי בתשלום |
| Monthly Active Paid Users | כמות משתמשים בעלי מנוי בתשלום במהלך החודש |
| Monthly Retention Rate | שיעור שימור לקוחות משלמים |
| Monthly Churn Rate | שיעור נטישת לקוחות משלמים |

### פרמטרים עסקיים

הפרמטרים מנוהלים באופן מרכזי בקובץ `dbt_project.yml`, כדי להימנע מהטמעת ערכים קבועים במספר מודלים.

```yaml
vars:
  trial_duration_days: 7
  conversion_observation_days: 1
  data_as_of_date: '2026-11-30'
```

| פרמטר | ערך | משמעות |
|---|---|---|
| Trial Duration | 7 ימים | משך תקופת הניסיון |
| Conversion Observation | יום אחד | חלון תצפית נוסף |
| Data As Of Date | 30.11.2026 | תאריך החתך של הנתונים |

הפרמטרים מבוססים על הנחות העבודה של הפרויקט ואינם מייצגים בהכרח את מדיניות עסקית של חברה מסוימת.

---

## 3. 🛠️ טכנולוגיות וכלים | Technology Stack

| רכיב | טכנולוגיה | שימוש |
|---|---|---|
| Data Sources | CSV | נתוני מקור סינתטיים |
| Cloud Data Warehouse | Snowflake | אחסון ועיבוד נתונים |
| Transformation Framework | dbt | טרנספורמציות ומידול |
| Development Environment | Snowflake Workspaces | פיתוח והרצת הפרויקט |
| Programming | SQL | עיבוד ולוגיקה עסקית |
| Configuration | YAML | הגדרות, תיעוד ובדיקות |
| Templating | Jinja | לוגיקה דינמית ותלויות |
| Data Quality | dbt Tests | בדיקות איכות נתונים |
| Visualization | Power BI | שכבת תצוגה מתוכננת |
| Version Control | Git / GitHub | ניהול גרסאות והפצת הפרויקט |
| AI Assistance | ChatGPT | סיוע בפיתוח, סקירה ותיעוד |

### גרסאות סביבת העבודה

- dbt: `1.9.4`
- Snowflake Adapter: `1.9.2`

---

## 4. 📂 מקורות הנתונים | Source Data

הפרויקט מבוסס על חמישה קובצי CSV המכילים נתוני פעילות, משתמשים, מנויים ותשלומים.

הנתונים מכסים תקופת תצפית של שלושה חודשים, המסתיימת בנובמבר 2026.

| Source Table | Grain | Primary Identifier | תיאור |
|---|---|---|---|
| RAW_USERS | User | USER_ID | משתמשים ומאפייני הרשמה |
| RAW_SUBSCRIPTIONS | Subscription | SUBSCRIPTION_ID | מנויים ומחזור חיי המנוי |
| RAW_PAYMENTS | Payment | PAYMENT_ID | תשלומים ראשוניים וחידושים |
| RAW_EVENTS | Event | EVENT_ID | אירועים ופעילות באפליקציה |
| RAW_SESSIONS | Session | C1 / SESSION_ID | פעילות המשתמשים לפי סשנים |

### קשרים לוגיים בין מקורות הנתונים

```mermaid
erDiagram
    USERS ||--o{ SUBSCRIPTIONS : has
    SUBSCRIPTIONS ||--o{ PAYMENTS : generates
    USERS ||--o{ PAYMENTS : makes
    USERS ||--o{ EVENTS : performs
    USERS ||--o{ SESSIONS : starts
```

הקשרים מייצגים את המודל הלוגי של הנתונים. שלמות המפתחות והקשרים נבדקת באמצעות dbt Tests.

### התפלגות נתוני המקור לאחר ניקוי

| Category | Value | Records |
|---|---|---:|
| Payment Type | Initial | 1,489 |
| Payment Type | Renewal | 584 |
| Subscription Plan | Monthly | 2,065 |
| Subscription Plan | Annual | 764 |
| Subscription Status | Active | 1,338 |
| Subscription Status | Cancel Pending | 49 |
| Subscription Status | Expired | 102 |
| Subscription Status | Trial Expired | 1,039 |
| Subscription Status | Trialing | 301 |

סה״כ:

- 2,829 רשומות מנוי.
- 2,073 רשומות תשלום.
- 1,489 רשומות תשלום ראשוני.

מספר רשומות התשלום הראשוני אינו בהכרח מספר המשתמשים המשלמים הייחודיים.

---

## 5. 🏗️ ארכיטקטורת הפתרון | Data Architecture

הפרויקט מבוסס על ארכיטקטורת Medallion, המפרידה בין נתוני המקור, תהליכי טיוב הנתונים והמודלים העסקיים.

```mermaid
flowchart TD
    A["CSV Source Files"] --> B["BRONZE - Raw Data"]
    B --> C["SILVER - Staging"]
    C --> D["SILVER - Intermediate"]
    C --> E["GOLD - Dimensions and Facts"]
    D --> E
    E --> F["Business KPI Analyses"]
    E -.-> G["Power BI - Planned"]

    classDef bronze fill:#CD7F32,color:#fff,stroke:#9C5B24
    classDef silver fill:#64748B,color:#fff,stroke:#475569
    classDef gold fill:#D4AF37,color:#111,stroke:#A68A2D
    classDef analytics fill:#2563EB,color:#fff,stroke:#1D4ED8

    class B bronze
    class C,D silver
    class E gold
    class F,G analytics
```

### אחריות השכבות

| Layer | Responsibility |
|---|---|
| Bronze | שמירת נתוני המקור ללא שינוי של הלוגיקה העסקית |
| Silver – Staging | ניקוי, המרות, סטנדרטיזציה והסרת כפילויות |
| Silver – Intermediate | עיבוד לוגיקה עסקית מורכבת ומודלים לשימוש חוזר |
| Gold | טבלאות ממד ועובדה המוכנות לצריכה אנליטית |
| Business Analyses | שאילתות לחישוב ולהצגת מדדים עסקיים |
| BI | הצגת מדדים, מגמות ותובנות למשתמשים עסקיים |

### למה חשוב להפריד בין השכבות?
- **מניעת אובדן מידע (Data Preservation)** – שמירת נתוני המקור ב-Bronze מאפשרת לשנות החלטות ניקוי בעתיד מבלי לאבד את המידע המקורי.
- **עיבוד מחדש (Reprocessing)** – ניתן לתקן לוגיקה ולבנות מחדש מודלים מתוך נתוני המקור השמורים, ללא משיכה חוזרת ממערכת המקור.
- **הפרדת תלויות (Decoupling)** – הפרדת קליטת הנתונים מעיבודם מאפשרת לתכנן תהליכים שבהם תקלה בטרנספורמציה אינה עוצרת בהכרח את קליטת הנתונים.
- **חקירת תקלות (Debugging & Auditing)** – השוואה בין השכבות מאפשרת לזהות האם חריגה הגיעה מהמקור או נוצרה במהלך העיבוד.
- **שימוש חוזר (Reusability)** – ניקוי וטיוב פעם אחת בשכבת Silver מאפשרים למספר מודלים עסקיים לצרוך נתונים עקביים ללא שכפול לוגיקה.

**דוגמה מהפרויקט:** בדיקת הייחודיות של `event_id` בשכבת Bronze החזירה אזהרה עבור 6,203 מזהים שאינם ייחודיים, בעוד שבדיקת הייחודיות בשכבת Silver עברה בהצלחה. כך נשמר המידע המקורי לצד מודל נקי לצריכה אנליטית.

המטרה אינה לייצר שלוש שכבות רק כי זו ארכיטקטורה מקובלת, אלא לבנות תשתית נתונים אמינה, גמישה, ניתנת להרחבה ולתחזוקה לאורך זמן.

---

## 6. 📁 מבנה הפרויקט | dbt Project Structure

```text
B2C Product_analytics/
│
├── models/
│   │
│   ├── bronze/
│   │   └── sources.yml
│   │
│   ├── silver/
│   │   │
│   │   ├── stg/
│   │   │   ├── stg_users.sql
│   │   │   ├── stg_subscriptions.sql
│   │   │   ├── stg_payments.sql
│   │   │   ├── stg_events.sql
│   │   │   ├── stg_sessions.sql
│   │   │   └── schema.yml
│   │   │
│   │   └── Intermediate/
│   │       ├── int_paid_subscriptions.sql
│   │       ├── int_trial_conversion.sql
│   │       └── schema.yml
│   │
│   └── gold/
│       ├── dim_users.sql
│       ├── fct_trial_conversion.sql
│       ├── fct_paid_subscriptions.sql
│       ├── fct_monthly_paid_users.sql
│       └── schema.yml
│
├── analyses/
│   └── business_kpis/
│       ├── trial_to_paid_conversion.sql
│       ├── monthly_active_paid_users.sql
│       └── retention_and_churn.sql
│
├── macros/
├── seeds/
├── snapshots/
├── tests/
│
├── dbt_project.yml
└── dbt_projects_profiles.yml

README.md  (repository root)
```

התרשים מציג את רכיבי הליבה של הפרויקט.

### עקרונות ארגון

- הפרדה בין שכבות הנתונים.
- שימוש בשמות קבצים בפורמט `snake_case`.
- הפרדה בין מודלים עסקיים לשאילתות אנליטיות.
- תיעוד מודלים ועמודות באמצעות `schema.yml`.
- ניהול תלויות בין מודלים באמצעות `ref()`.
- הפניה למקורות נתונים באמצעות `source()`.

---

## 7. 🥉 שכבת Bronze | Raw Data

שכבת Bronze מייצגת את נתוני המקור כפי שנקלטו מקובצי ה-CSV.

הטבלאות נשמרות ב-Snowflake תחת סכמת `RAW` בבסיס הנתונים `FACETUNE_DB`.

### אחריות השכבה

- שמירת נתוני המקור.
- שמירה על יכולת שחזור ועיבוד מחדש.
- הגדרת מקורות הנתונים ב-dbt.
- ביצוע בדיקות ראשוניות על איכות המקורות.
- זיהוי חריגות לפני העברת הנתונים לשכבות הבאות.

מקורות הנתונים מוגדרים בקובץ:

`models/bronze/sources.yml`

### טיפול בנתונים לא תקינים

במהלך בדיקות איכות הנתונים זוהו כפילויות של מזהי אירועים בטבלת `RAW_EVENTS`.

הכפילויות נשמרות בשכבת המקור לצורך שקיפות ויכולת שחזור, ומטופלות בשכבת Silver.

בדיקת הייחודיות בשכבת Bronze מוגדרת כאזהרה, בעוד שבשכבת Silver נדרשת ייחודיות מלאה של `event_id`.

---

## 8. 🥈 שכבת Silver | Data Transformation

שכבת Silver מחולקת לשני סוגי מודלים:

- Staging Models
- Intermediate Models

### 8.1 Staging Models

מודלי Staging אחראים על ניקוי וסטנדרטיזציה של כל מקור נתונים בנפרד.

| Model | Grain | Materialization |
|---|---|---|
| stg_users | User | View |
| stg_subscriptions | Subscription | View |
| stg_payments | Payment | View |
| stg_events | Event | Incremental |
| stg_sessions | Session | View |

### טרנספורמציות מרכזיות

| Transformation | מטרה |
|---|---|
| TRIM | הסרת רווחים מיותרים |
| NULLIF | המרת מחרוזות ריקות ל-NULL |
| LOWER / UPPER | סטנדרטיזציה של ערכים |
| CAST | המרת טיפוסי נתונים |
| TRY_CAST | טיפול בהמרות שעלולות להיכשל |
| COALESCE | טיפול בערכים חסרים בהתאם למשמעות העסקית |
| DISTINCT | הסרת רשומות זהות |
| ROW_NUMBER | דירוג גרסאות של רשומות |
| QUALIFY | בחירת הרשומה הרלוונטית |
| Date Derivation | יצירת שדות תאריך לצריכה אנליטית |

### טיפול לפי מודל

**stg_users**

ניקוי מזהי משתמשים, סטנדרטיזציה של מאפייני הרשמה ויצירת שדה `signup_date`.

**stg_subscriptions**

ניקוי מזהי מנויים, סטנדרטיזציה של סוגי מנויים וסטטוסים ושמירה על תאריכי מחזור חיי המנוי.

**stg_payments**

ניקוי מזהי תשלומים, סוגי תשלום ומטבעות, תוך שמירה על ערכים כספיים ויצירת `paid_date`.

**stg_events**

ניקוי מזהי אירועים ומאפייני פעילות, יצירת `event_date` והסרת כפילויות לפי מועד קליטת הרשומה.

מודל זה תומך בעיבוד מצטבר באמצעות Incremental Merge.

**stg_sessions**

טיפול בשמות עמודות גנריים שהתקבלו מקובץ המקור, הסרת שורת הכותרת שנקלטה כרשומה, המרת תאריכים וחישוב משך הסשן בשניות.

### 8.2 Intermediate Models

מודלי Intermediate מרכזים לוגיקה עסקית לשימוש חוזר ומפרידים אותה מתהליכי ניקוי הנתונים.

| Model | Grain | Responsibility |
|---|---|---|
| int_trial_conversion | User | זיהוי תקופת ניסיון, זכאות להמרה והמרה לתשלום |
| int_paid_subscriptions | Subscription | עיבוד תקופות מנוי בתשלום, תשלומים והכנסות |

### עקרונות מידול

- הגדרת Grain ברור לכל מודל.
- הפרדת לוגיקה עסקית מורכבת ממודלי Staging.
- צמצום הסיכון להכפלת רשומות בעת ביצוע JOIN.
- ריכוז כללים עסקיים במודלים לשימוש חוזר.
- שמירה על אוכלוסיית משתמשים שלא ביצעו המרה.

שני מודלי Intermediate מוגדרים כ-Views.

---

## 9. 🥇 שכבת Gold | Business Data Marts

שכבת Gold מכילה מודלים עסקיים המוכנים לצריכה אנליטית ולחיבור לכלי BI.

המודלים בנויים בהתאם לעקרונות Dimensional Modeling, תוך הפרדה בין Dimensions לבין Facts.

### מודלים עסקיים

| Model | Type | Grain |
|---|---|---|
| dim_users | Dimension | User |
| fct_trial_conversion | Fact | User |
| fct_paid_subscriptions | Fact | Subscription |
| fct_monthly_paid_users | Fact | User + Month |

### Dimension – dim_users

טבלת ממד מרכזית המכילה את מאפייני המשתמשים.

הטבלה מאפשרת פילוח של מדדים עסקיים בהתאם למאפייני המשתמש, כגון:

- Country
- Platform
- Acquisition Channel
- Signup Date
- Signup Cohort

### Fact – fct_trial_conversion

טבלת עובדה למדידת תהליך ההמרה מתקופת ניסיון למנוי בתשלום.

הטבלה כוללת מדדים המשמשים לחישוב:

- Total Trials
- Eligible Trials
- Converted Users
- Conversion Rate

### Fact – fct_paid_subscriptions

טבלת עובדה ברמת מנוי, המאפשרת ניתוח של מנויים בתשלום, תשלומים והכנסות.

### Fact – fct_monthly_paid_users

טבלת עובדה ברמת משתמש וחודש, המשמשת לחישוב פעילות לקוחות משלמים, שימור ונטישה.

הטבלה כוללת את האינדיקטורים:

- `is_active_during_month`
- `is_active_start`
- `is_active_end`
- `is_retained`
- `is_churned`

### מודל הנתונים הלוגי

```mermaid
erDiagram
    DIM_USERS ||--o| FCT_TRIAL_CONVERSION : user_id
    DIM_USERS ||--o{ FCT_PAID_SUBSCRIPTIONS : user_id
    DIM_USERS ||--o{ FCT_MONTHLY_PAID_USERS : user_id
```

כל ארבעת המודלים בשכבת Gold נשמרים כטבלאות פיזיות ב-Snowflake.

---

## 10. 📊 מדדים עסקיים | Business KPIs

השאילתות העסקיות מנוהלות בתיקייה ייעודית:

`analyses/business_kpis/`

כל שאילתה מבוססת על המודלים בשכבת Gold באמצעות `ref()`.

השאילתות אינן יוצרות טבלאות פיזיות, אלא משמשות לחישוב מדדים, אימות תוצאות וצריכה אנליטית.

### 10.1 Trial-to-Paid Conversion Rate

**File:** `trial_to_paid_conversion.sql`

מדידת שיעור המשתמשים שהפכו ללקוחות משלמים מתוך אוכלוסיית המשתמשים הזכאים למדידת המרה.

**Formula:**

`Converted Users / Eligible Trials × 100`

**Validated Results:**

| Metric | Value |
|---|---:|
| Total Trials | 2,829 |
| Eligible Trials | 2,493 |
| Converted Users | 1,465 |
| Non-Converted Eligible Users | 1,028 |
| Conversion Rate | **58.76%** |

משתמשים שחלון ההמרה שלהם טרם הסתיים אינם נכללים במכנה בהתאם להגדרת הזכאות.

### 10.2 Monthly Active Paid Users

**File:** `monthly_active_paid_users.sql`

מדידת מספר המשתמשים שהיו בעלי זכאות למנוי בתשלום במהלך החודש.

**Formula:**

`SUM(is_active_during_month)`

החישוב מתבסס על Grain של משתמש וחודש, המאפשר ספירה ללא כפילות של משתמשים באותו חודש.

המדד מתייחס לפעילות המנוי בתשלום ולא בהכרח לפעילות בפועל באפליקציה.

### 10.3 Monthly Retention Rate

**File:** `retention_and_churn.sql`

מדידת שיעור המשתמשים המשלמים שהיו פעילים בתחילת החודש ונשארו פעילים בסופו.

**Formula:**

`Retained Users / Active Users Start × 100`

### 10.4 Monthly Churn Rate

**File:** `retention_and_churn.sql`

מדידת שיעור המשתמשים המשלמים שהיו פעילים בתחילת החודש ואינם פעילים בסופו.

**Formula:**

`Churned Users / Active Users Start × 100`

### תוצאות שימור ונטישה

| Metric | Sep 2026 | Oct 2026 | Nov 2026 |
|---|---:|---:|---:|
| Active Users Start | 0 | 172 | 735 |
| Active Users End | 172 | 735 | 1,387 |
| Retained Users | 0 | 158 | 647 |
| Churned Users | 0 | 14 | 88 |
| Retention Rate | N/A | 91.86% | 88.03% |
| Churn Rate | N/A | 8.14% | 11.97% |

### כללי תקינות

- שיעורי ההמרה, השימור והנטישה נמצאים בטווח של 0%–100%.
- סכום המשתמשים שנשמרו ונטשו שווה לאוכלוסייה בתחילת החודש.
- שיעורי השימור והנטישה משלימים ל-100% כאשר המכנה אינו אפס.
- יתרת המשתמשים בסוף החודש תואמת ליתרת תחילת החודש הבא בתקופה שנבדקה.
- במקרה של מכנה אפס מוחזר `NULL`.

מדד השימור המיושם הוא שימור חודשי לפי נקודות תחילת וסוף חודש. מדד 30-Day Retention, אם נדרש בנפרד, מחייב הגדרה וחישוב ייעודיים.

---

## 11. 🛡️ איכות נתונים | Data Quality & Testing

איכות הנתונים מנוהלת כחלק אינטגרלי מתהליך ה-ELT באמצעות dbt Tests.

הבדיקות מוגדרות ברמת מקורות הנתונים והמודלים בשכבות Bronze, Silver ו-Gold.

### סוגי בדיקות

| Test Type | Purpose |
|---|---|
| unique | אימות ייחודיות מפתחות |
| not_null | אימות שדות חובה |
| relationships | אימות שלמות קשרים בין טבלאות |
| accepted_values | אימות ערכים עסקיים מותרים |
| Composite Uniqueness | אימות Grain המורכב ממספר שדות |

### תוצאות הרצה אחרונה – 23.12.2026

| Status | Count |
|---|---:|
| Total Tests | 113 |
| Passed | 112 |
| Warnings | 1 |
| Errors | 0 |
| Skipped | 0 |

**שיעור בדיקות שעברו ללא אזהרה: 99.12%.**

### טיפול בכפילויות בשכבת Bronze

בדיקת המקור:

`source_unique_bronze_raw_events_event_id`

החזירה אזהרה בגין 6,203 מזהי אירועים שאינם ייחודיים.

לאחר עיבוד הנתונים בשכבת Silver, הבדיקה:

`unique_stg_events_event_id`

עברה בהצלחה.

בנוסף, עברו בהצלחה בדיקות שדות החובה של האירועים ובדיקת הקשר בין האירועים למשתמשים.

תוצאות אלו מדגימות את ההפרדה בין שמירת נתוני המקור לבין יצירת שכבת נתונים נקייה ואמינה.

### בדיקות עסקיות

בוצעו הרצות ואימותי עקביות של שאילתות המדדים העסקיים.

בדיקות מבניות מוצלחות אינן מחליפות בדיקות של נכונות הלוגיקה העסקית. בדיקות עסקיות אוטומטיות נוספות הן אפשרות להרחבת הפרויקט.

---

## 12. ⚡ עיבוד מצטבר | Incremental Processing

מודל `stg_events` הוגדר כ-Incremental Model, במטרה להדגים תמיכה יעילה בנתוני אירועים הגדלים לאורך זמן.

במקום לעבד מחדש את כלל הנתונים בכל הרצה, המודל מעבד חלון רלוונטי של נתונים ומעדכן את טבלת היעד.

### הגדרת המודל

```sql
{{
    config(
        materialized='incremental',
        unique_key='event_id',
        incremental_strategy='merge'
    )
}}
```

### אסטרטגיית העיבוד

| Component | Configuration |
|---|---|
| Model | stg_events |
| Materialization | Incremental |
| Strategy | Merge |
| Unique Key | event_id |
| Watermark | ingested_at |
| Lookback Window | 3 Days |

### תהליך העיבוד

```mermaid
flowchart TD
    A["RAW_EVENTS"] --> B{"Incremental Run?"}
    B -->|No| C["Read All Records"]
    B -->|Yes| D["Read Watermark with 3-Day Lookback"]
    C --> E["Clean and Standardize"]
    D --> E
    E --> F["Deduplicate by EVENT_ID"]
    F --> G["Prevent Older Version Overwrites"]
    G --> H["Create or Merge into STG_EVENTS"]
    H --> I["Data Quality Tests"]
```

### החלטות הנדסיות

**Watermark**

השימוש ב-`ingested_at` במקום `event_at` מאפשר לטפל באירועים שהתרחשו בעבר אך נקלטו במערכת במועד מאוחר יותר.

**Lookback Window**

חלון עיבוד חוזר של שלושה ימים מאפשר עיבוד מחדש של נתונים רלוונטיים ועדכונים שהגיעו באיחור.

**Deduplication**

כאשר קיימות מספר גרסאות של אותו אירוע, המודל משתמש ב-`ROW_NUMBER()` וב-`QUALIFY` כדי לבחור את הרשומה בעלת מועד הקליטה העדכני ביותר.

**Merge Strategy**

אסטרטגיית Merge מאפשרת הוספת אירועים חדשים ועדכון אירועים קיימים בהתאם למפתח הייחודי.

**Version Protection**

המנגנון מונע דריסה של רשומה קיימת באמצעות גרסה בעלת מועד קליטה ישן יותר.

### תוצאות אימות

| Validation | Result |
|---|---|
| Initial Full Refresh | Passed |
| Subsequent Incremental Run | Passed |
| Event ID Uniqueness | Passed |
| Duplicate Events in Target | 0 |
| Data Quality Tests | 112 Passed, 1 Warning |
| Execution Errors | 0 |

הרצת ה-Incremental החוזרת דיווחה על 13,479 רשומות שהושפעו מהעיבוד. מספר זה אינו מייצג בהכרח אירועים חדשים, מאחר שהמודל מעבד מחדש גם רשומות מחלון החפיפה.

### שיקולים לסביבת Production

- התאמת חלון העיבוד לדפוסי קליטת הנתונים.
- טיפול ברשומות המגיעות מחוץ לחלון העיבוד.
- הוספת מנגנון הכרעה עבור רשומות בעלות חותמת זמן זהה.
- בדיקות מבוקרות להוספת אירוע חדש ולעדכון אירוע קיים.
- השוואת תוצאות Incremental מול Full Refresh.
- תזמון הרצות וניטור תקלות.

---

## 13. 📈 שכבת BI | Dashboard

שכבת התצוגה המתוכננת מבוססת על Power BI, תוך שימוש במודלים העסקיים בשכבת Gold.

### מבנה הדשבורד המתוכנן

**Executive Overview**

- Trial-to-Paid Conversion Rate
- Monthly Active Paid Users
- Monthly Retention Rate
- Monthly Churn Rate

**Conversion Analysis**

- Total Trials
- Eligible Trials
- Converted Users
- Conversion by Signup Cohort

**Subscription Analysis**

- Monthly Paid Users Trend
- Retention Trend
- Churn Trend

**Business Segmentation**

- Country
- Platform
- Acquisition Channel
- Signup Cohort

### עקרונות BI

- שימוש במודלים ממדיים.
- הגדרת קשרים בין Dimensions ו-Facts.
- שימוש במונים ובמכנים לצורך חישוב שיעורים משוקללים.
- הימנעות מממוצע פשוט של אחוזים.
- שמירה על הגדרות עסקיות אחידות.
- הימנעות משכפול לוגיקת מחזור חיי המנוי בשכבת התצוגה.

Power BI ישמש כשכבת צריכה והצגה, בעוד שהלוגיקה העסקית המרכזית מנוהלת ב-dbt וב-Snowflake.

**Status:** Planned.

---

## 14. 🚀 הרצת הפרויקט | Execution Guide

הפרויקט מפותח ומורץ באמצעות dbt Projects בתוך Snowflake Workspaces.

### בניית כלל המודלים והרצת הבדיקות

```bash
dbt build --target dev
```

### הרצת כלל המודלים

```bash
dbt run --target dev
```

### הרצת בדיקות איכות נתונים

```bash
dbt test --target dev
```

### יצירה מחדש של המודל המצטבר

```bash
dbt run --select stg_events --full-refresh
```

### הרצה מצטברת

```bash
dbt run --select stg_events
```

### קומפילציה של השאילתות העסקיות

```bash
dbt compile --select path:analyses/business_kpis
```

הקומפילציה ממירה את הפניות `ref()` לשמות האובייקטים המתאימים ב-Snowflake.

ניתן להריץ את השאילתות המקומפלות מתוך תיקיית `target/compiled` לצורך הצגת התוצאות.

### הרצה באמצעות Snowflake Workspace

```sql
EXECUTE DBT PROJECT FROM WORKSPACE
    "USER$"."PUBLIC"."facetune-analytics"
    PROJECT_ROOT='/facetune_analytics'
    ARGS='build --target dev';
```

### דרישות סביבת עבודה

- חשבון Snowflake פעיל.
- Warehouse זמין.
- הרשאות גישה למקורות הנתונים.
- הגדרת dbt Target מתאימה.
- טעינת קובצי המקור לסכמת RAW.

פרטי התחברות וסיסמאות אינם נשמרים במאגר הקוד.

---

## 15. 🧠 החלטות הנדסיות ומגבלות | Engineering Decisions

### Materialization Strategy

| Layer / Model | Materialization | Reason |
|---|---|---|
| Bronze | Table | שמירת נתוני מקור |
| Staging | View | טרנספורמציות וניקוי נתונים |
| stg_events | Incremental | תמיכה בעיבוד מצטבר |
| Intermediate | View | הפרדת לוגיקה עסקית לשימוש חוזר |
| Gold | Table | מודלים מוכנים לצריכה אנליטית |
| Business KPIs | Analysis | חישוב מדדים ללא יצירת טבלאות |

אסטרטגיית ה-Materialization מוגדרת ברמת השכבות, עם אפשרות לדריסה ברמת מודל ספציפי.

### Maintainability

- שימוש במודלים קטנים בעלי אחריות מוגדרת.
- ניהול תלויות באמצעות `ref()`.
- ניהול מקורות באמצעות `source()`.
- הגדרת פרמטרים עסקיים באופן מרכזי.
- שימוש בשמות עקביים וברורים.
- תיעוד מודלים ועמודות באמצעות YAML.

### Data Modeling

- הגדרת Grain לכל מודל.
- הפרדה בין Dimensions לבין Facts.
- מניעת Fan-Out בעת חיבור טבלאות.
- שמירה על מדדים הניתנים לאגרגציה.
- הפרדת תהליכי ניקוי מלוגיקה עסקית.

### Data Limitations

- הנתונים סינתטיים ומוגבלים לתקופת תצפית של שלושה חודשים.
- סטטוס המנוי מייצג תמונת מצב נכון ל-30.11.2026.
- נתוני התשלום אינם כוללים שדה מפורש של הצלחת התשלום.
- תאריכי סיום זכאות למנוי אינם מסופקים ישירות במקור.
- לא לכל מקורות הנתונים קיים שדה עדכון המאפשר הכרעה בין גרסאות סותרות.
- מדדי השימור מבוססים על פעילות מנוי ולא על פעילות באפליקציה.
- חלון ה-Incremental אינו מבטיח קליטת כל רשומה המגיעה באיחור חריג.

### Future Improvements

- Automated Data Ingestion
- Scheduled dbt Builds
- Data Freshness Monitoring
- CI/CD Integration
- Automated Business Logic Tests
- Incremental Reconciliation
- Production Deployment
- Dashboard Enhancement

הרחבות אלו אינן מוצגות כחלק מהיכולות שכבר הושלמו.

---

## 16. 🤖 שימוש בכלי AI | AI-Assisted Development

במהלך הפרויקט נעשה שימוש בכלי AI לצורך:

- סיוע בתכנון ארכיטקטורת הנתונים.
- סקירת שאילתות SQL.
- בחינת חלופות מידול.
- הגדרת בדיקות איכות נתונים.
- סקירת לוגיקה עסקית.
- שיפור קריאות הקוד והתיעוד.

הקוד וההמלצות נבחנו מול מבנה הנתונים, הורצו בפועל ב-Snowflake ונבדקו באמצעות dbt Tests ושאילתות אימות.

השימוש ב-AI נועד לייעל את תהליך הפיתוח ולתמוך בקבלת החלטות הנדסיות, ולא להחליף את תהליך הבקרה והאימות.

---

## 17. ✅ סטטוס הפרויקט | Project Status

| Milestone | Status |
|---|---|
| Source Data Loading | ✅ Completed |
| Bronze Layer | ✅ Completed |
| Silver – Staging | ✅ Completed |
| Silver – Intermediate | ✅ Completed |
| Gold – Dimensions & Facts | ✅ Completed |
| Data Quality Tests | ✅ Completed – 1 Warning |
| Business KPI Queries | ✅ Completed |
| KPI Execution & Consistency Checks | ✅ Completed |
| Incremental Implementation | ✅ Completed |
| Incremental Execution & Uniqueness | ✅ Completed |
| Controlled Incremental Insert / Update Tests | ⏳ Pending |
| Final KPI Requirements Review | ⏳ Pending |
| Project Documentation | ✅ Updated |
| Power BI Dashboard | ⏳ Planned |
| GitHub Publication | ✅ Completed |
| Automated Scheduling | ⏳ Future Improvement |

---

## 🏁 Summary

הפרויקט מדגים בניית תשתית BI מודולרית באמצעות Snowflake ו-dbt, החל מנתוני המקור ועד למודלים עסקיים מוכנים לצריכה אנליטית.

### Project Highlights

- 5 Source Tables
- 11 dbt Models
- 5 Staging Models
- 2 Intermediate Models
- 4 Gold Models
- 3 Business Analysis Files
- 4 Business KPIs
- 113 Data Quality Tests
- Incremental Merge Processing
- 0 Execution Errors in the Latest Validation Runs

הפתרון משלב עקרונות Data Engineering, Analytics Engineering ו-BI Engineering, תוך התמקדות באיכות נתונים, תחזוקתיות, מידול עסקי ויכולת הרחבה.

---

**Developed by Tal Cohen**

BI Engineering | Analytics Engineering | Data Engineering

Snowflake · dbt · SQL · Data Modeling · Business Intelligence
