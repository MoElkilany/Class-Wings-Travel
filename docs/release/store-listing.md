# Store listing — Class Wings (draft)

Fill the `[…]` items before submitting. All texts are Arabic (primary language: Arabic). Bundle id / package: `com.classwings.travel`.

## Common

| Field | Value |
|---|---|
| App name (≤ 30) | كلاس وينجز للعمرة |
| Subtitle / short description (≤ 30 iOS, ≤ 80 Play) | رحلتك للعمرة خطوة بخطوة مع كلاس وينجز |
| Category | Travel (السفر) |
| Price | Free |
| Privacy policy URL | https://class-wings-family.web.app/privacy |
| Support URL / email | [support page or email] |
| Copyright | © 2027 [legal company name] |
| Age rating | 4+ / Everyone (no user-generated public content; album photos are seen by the trip only) |

### Full description

```
تطبيق كلاس وينجز للسياحة بيرافقك في رحلة العمرة من أول الحجز لحد الرجوع.

قبل ما تحجز:
• شوف كل رحلات العمرة والعروض وأسعار كل نوع غرفة.
• دليل المعتمر بالصور خطوة بخطوة.
• اسأل فريق المبيعات على واتساب بضغطة.

بعد الحجز (برقم موبايلك وكود الدخول من الشركة):
• تفاصيل رحلتك: الطيران، الفنادق، البرنامج، والعد التنازلي.
• ارفع أوراقك (الجواز والصورة) وتابع حالتها.
• التأشيرة على موبايلك، وتفتح من غير إنترنت.
• المدفوعات والباقي.
• رقم المشرف وزرار طوارئ.
• رابط لأهلك يتابعوا محطات الرحلة.
• بعد الرحلة: شهادة العمرة باسمك وألبوم صور الرحلة.

لمشرفي الأفواج: التجمعات والحضور، محطات الرحلة، الألبوم، وإشعارات للفوج كله.

التطبيق بالعربي وبخط كبير وواضح.
```

### Keywords (iOS, ≤ 100 chars, comma-separated)

`عمرة,حج,رحلات عمرة,تأشيرة عمرة,مكة,المدينة,سياحة دينية,كلاس وينجز,معتمر,دليل العمرة`

## Assets still needed

| Asset | Spec | Status |
|---|---|---|
| App icon | 1024×1024 PNG, no transparency (iOS); 512×512 (Play) | needs the Class Wings logo |
| Android adaptive icon | foreground 432×432 + background color `#2E1A4F` | needs logo |
| Splash | logo on `#2E1A4F` | needs logo |
| Play feature graphic | 1024×500 | needs logo |
| iPhone screenshots | 6.9" (1320×2868) and 6.5" (1242×2688), 3–10 each | take from a staging build: guest trips, trip details, home countdown, documents, visa, emergency, certificate |
| Android screenshots | phone, 2–8 | same screens |
| Certificate logo | replace the text wordmark (`CertificateStrings.wordmark`) | needs logo |

## Review notes (App Store "App Review Information")

- Sign-in: provide a **demo pilgrim** and **demo supervisor** (phone + access code) on a staging-like demo trip in production. Codes can be revoked after review.
- Explain: no in-app purchases or payments; bookings are paid at the agency.
- Notifications are used for trip updates only.

## Data safety (Play) / App Privacy (iOS)

| Data | Collected | Linked to user | Purpose |
|---|---|---|---|
| Name, phone | yes | yes | app functionality (booking) |
| Photos (passport, personal photo, receipts) | yes | yes | app functionality (visa) |
| Other IDs (passport number) | yes | yes | app functionality (visa) |
| Crash logs, diagnostics | yes | no | app functionality / analytics |
| App interactions (analytics events) | yes | no | analytics |
| Device ID (push token) | yes | yes | app functionality (notifications) |

Not sold, not used for tracking or ads. Data encrypted in transit. Users can request deletion (privacy policy → contact).
