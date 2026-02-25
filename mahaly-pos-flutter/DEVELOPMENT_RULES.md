# 📋 Mahaly POS - Development Rules
## قواعد التطوير الإلزامية

---

## ⚠️ هذه القواعد إلزامية 100% - أي انتهاك لها مرفوض

---

## 1. 🚫 ممنوع القيم المثبتة (Hardcoded Values)

### ❌ خطأ:
```dart
Text('مرحباً');
Container(color: Color(0xFF1A6644));
Padding(padding: EdgeInsets.all(16));
```

### ✅ صحيح:
```dart
Text(context.l10n.welcome);
Container(color: context.colorScheme.primary);
Padding(padding: EdgeInsets.all(AppDimensions.paddingM));
```

---

## 2. 🎨 الألوان من Theme فقط

### المصادر المسموحة:
- `context.colorScheme.primary`
- `context.colorScheme.secondary`
- `AppColors.success`
- `AppColors.warning`
- `AppColors.error`

### ❌ ممنوع:
```dart
Colors.green
Color(0xFF...)
```

---

## 3. 📏 المقاسات من Constants فقط

### استخدم:
```dart
import 'package:mahaly_pos/core/constants/dimensions.dart';

// Spacing
AppDimensions.spacingS  // 8
AppDimensions.spacingM  // 12
AppDimensions.spacingL  // 16

// Padding
AppDimensions.paddingS  // 8
AppDimensions.paddingM  // 16

// Radius
AppDimensions.radiusM   // 12
AppDimensions.radiusL   // 16
```

---

## 4. 🌍 النصوص من Localization فقط

### المكان: `lib/core/localization/arb/app_ar.arb`

```json
{
  "welcome": "مرحباً",
  "login": "تسجيل الدخول",
  "invoices": "الفواتير"
}
```

### الاستخدام:
```dart
Text(context.l10n.welcome)
```

---

## 5. 🏗️ Clean Architecture

### الطبقات:
```
presentation/ → UI, Widgets, Providers
domain/       → Entities, Use Cases, Repositories (interfaces)
data/         → Models, Repositories (impl), DataSources
```

### قاعدة الاعتماد:
- presentation يعتمد على domain
- data يعتمد على domain
- domain لا يعتمد على أي طبقة

---

## 6. 📦 State Management (Riverpod)

### كل Provider في ملف منفصل:
```dart
// lib/features/auth/presentation/providers/auth_provider.dart

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() => const AuthState.initial();
}
```

---

## 7. 🔒 Immutable Models (Freezed)

```dart
@freezed
class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    required double price,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}
```

---

## 8. ⚡ Error Handling (Either)

```dart
Future<Either<Failure, Invoice>> getInvoice(String id);

// استخدام
final result = await getInvoice('123');
result.fold(
  (failure) => showError(failure.message),
  (invoice) => showInvoice(invoice),
);
```

---

## 9. 📝 Logging

### استخدم Logger Service فقط:
```dart
import 'package:mahaly_pos/core/logging/logger_service.dart';

AppLogger.info('User logged in');
AppLogger.error('Failed to sync', error: e, stackTrace: stackTrace);
AppLogger.debug('API response: $data');
```

### ❌ ممنوع:
```dart
print('...')
debugPrint('...')
```

---

## 10. 🗂️ File Naming

| النوع | التسمية | مثال |
|-------|---------|------|
| Widget | snake_case | `product_card.dart` |
| Page | snake_case + _page | `pos_page.dart` |
| Provider | snake_case + _provider | `cart_provider.dart` |
| Entity | snake_case | `invoice.dart` |
| Model | snake_case + _model | `invoice_model.dart` |
| Use Case | snake_case | `create_invoice.dart` |

---

## 11. 🎯 Widget Structure

```dart
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      // ...
    );
  }
}
```

---

## 12. 📱 Responsive Design

### استخدم:
```dart
import 'package:flutter_screenutil/flutter_screenutil.dart';

// للنصوص
Text('...', style: TextStyle(fontSize: 14.sp));

// للأبعاد
SizedBox(width: 16.w, height: 16.h);

// للـ MediaQuery
final isTablet = MediaQuery.of(context).size.width > 768;
```

---

## 13. 🖨️ Printing

### Platform-aware printing:
```dart
import 'package:mahaly_pos/core/printing/print_service.dart';

final result = await PrintService.printReceipt(receiptData);
// Automatically uses:
// - Thermal printer on mobile/desktop
// - Browser print on web
```

---

## 14. 🔐 Security

### كل البيانات الحساسة مشفرة:
```dart
import 'package:mahaly_pos/core/security/encryption_service.dart';

final encrypted = EncryptionService.encrypt(sensitiveData);
final decrypted = EncryptionService.decrypt(encrypted);
```

### التخزين الآمن:
```dart
import 'package:mahaly_pos/core/security/secure_storage.dart';

await SecureStorage.write(key: 'token', value: token);
final token = await SecureStorage.read(key: 'token');
```

---

## 15. 🧪 Testing

### كل feature يجب أن يحتوي على:
- Unit tests للـ Use Cases
- Widget tests للـ UI
- Integration tests للـ flows الرئيسية

```dart
// test/features/auth/domain/usecases/login_test.dart
void main() {
  group('Login UseCase', () {
    test('should return user on success', () async {
      // ...
    });
  });
}
```

---

## ✅ Checklist قبل كل Commit

- [ ] لا توجد قيم مثبتة (hardcoded)
- [ ] كل الألوان من Theme
- [ ] كل النصوص من Localization
- [ ] كل المقاسات من Constants
- [ ] لا يوجد print statements
- [ ] الكود متوافق مع Clean Architecture
- [ ] الملفات مسماة بشكل صحيح
