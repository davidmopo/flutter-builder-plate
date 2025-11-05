# Reusable Widgets - Quick Reference

## 🚀 Quick Start

### Import All Widgets

```dart
import 'package:your_app/core/widgets/widgets.dart';
```

Or import individually:

```dart
import 'package:your_app/core/widgets/custom_button.dart';
import 'package:your_app/core/widgets/custom_card.dart';
// etc.
```

## 📦 Component Categories

### 1. Buttons

```dart
// Primary
CustomButton(text: 'Submit', onPressed: () {})

// Outlined
CustomButton(text: 'Cancel', onPressed: () {}, isOutlined: true)

// Loading
CustomButton(text: 'Save', onPressed: () {}, isLoading: true)

// With Icon
CustomButton(text: 'Send', icon: Icons.send, onPressed: () {})
```

### 2. Text Fields

```dart
// Basic
CustomTextField(
  controller: controller,
  label: 'Email',
  hint: 'Enter email',
)

// Password
CustomTextField(
  controller: controller,
  label: 'Password',
  isPassword: true,
)

// With Icons
CustomTextField(
  controller: controller,
  prefixIcon: Icons.search,
  suffixIcon: Icons.clear,
)
```

### 3. Cards

```dart
// Basic
CustomCard(child: Text('Content'))

// Feature
FeatureCard(
  icon: Icons.star,
  title: 'Title',
  description: 'Description',
  color: AppColors.primary,
)

// Info
InfoCard.success(title: 'Success', message: 'Done!')
InfoCard.error(title: 'Error', message: 'Failed!')
InfoCard.warning(title: 'Warning', message: 'Careful!')
InfoCard.info(title: 'Info', message: 'Note this')
```

### 4. Dialogs

```dart
// Confirmation
final result = await CustomDialog.showConfirmation(
  context: context,
  title: 'Confirm',
  message: 'Are you sure?',
);

// Success/Error/Warning/Info
await CustomDialog.showSuccess(context: context, title: 'Success', message: 'Done!');
await CustomDialog.showError(context: context, title: 'Error', message: 'Failed!');
await CustomDialog.showWarning(context: context, title: 'Warning', message: 'Careful!');
await CustomDialog.showInfo(context: context, title: 'Info', message: 'Note this');

// Input
final text = await CustomDialog.showInput(
  context: context,
  title: 'Enter Name',
  hint: 'Your name',
);

// Selection
final item = await CustomDialog.showSelection(
  context: context,
  title: 'Choose',
  items: ['A', 'B', 'C'],
  itemBuilder: (item) => item,
);

// Loading
CustomDialog.showLoading(context: context);
CustomDialog.hideLoading(context);
```

### 5. Loaders

```dart
// Circular
CustomLoader()
CustomLoader(size: 50, color: AppColors.primary)

// Full Screen
FullScreenLoader(message: 'Loading...')

// Skeleton
CardLoader(height: 100)
ListLoader(itemCount: 5)

// Centered
CenteredLoader(message: 'Loading data...')

// Linear
CustomLinearProgress(value: 0.7)

// Refresh
CustomRefreshIndicator(
  onRefresh: () async {},
  child: ListView(...),
)
```

### 6. Empty States

```dart
// No Data
EmptyState.noData()
EmptyState.noData(
  message: 'Custom message',
  actionLabel: 'Add',
  onActionPressed: () {},
)

// No Results
EmptyState.noResults()

// No Connection
EmptyState.noConnection(onActionPressed: () {})

// Error
EmptyState.error(onActionPressed: () {})

// Coming Soon
EmptyState.comingSoon()

// Shortcuts
ErrorState(onRetry: () {})
NoInternetState(onRetry: () {})
```

### 7. App Bars

```dart
// Custom
CustomAppBar(
  title: 'Title',
  actions: [IconButton(...)],
)

// Gradient
CustomAppBar(
  title: 'Title',
  gradientColors: [AppColors.primary, AppColors.primaryDark],
)

// Search
SearchAppBar(
  hintText: 'Search...',
  onChanged: (value) {},
)

// Collapsible
CollapsibleAppBar(
  title: 'Title',
  imageUrl: 'https://...',
)
```

### 8. Badges

```dart
// Basic
CustomBadge(text: 'New')

// Variants
CustomBadge.primary('Primary')
CustomBadge.success('Success')
CustomBadge.error('Error')
CustomBadge.warning('Warning')
CustomBadge.info('Info')

// Notification
NotificationBadge(
  count: 5,
  child: Icon(Icons.notifications),
)

// Status
StatusBadge(status: 'Active', isActive: true)
StatusBadge(status: 'Inactive', isActive: false)
```

## 🎯 Common Patterns

### Form Screen

```dart
Column(
  children: [
    CustomTextField(
      controller: nameController,
      label: 'Name',
      prefixIcon: Icons.person,
    ),
    SizedBox(height: 16),
    CustomTextField(
      controller: emailController,
      label: 'Email',
      prefixIcon: Icons.email,
    ),
    SizedBox(height: 24),
    CustomButton(
      text: 'Submit',
      onPressed: _submit,
      isLoading: _isLoading,
    ),
  ],
)
```

### List Screen with States

```dart
Widget build(BuildContext context) {
  if (_isLoading) return CenteredLoader();
  if (_hasError) return ErrorState(onRetry: _retry);
  if (_items.isEmpty) return EmptyState.noData();
  
  return ListView.builder(
    itemCount: _items.length,
    itemBuilder: (context, index) {
      return FeatureCard(
        icon: Icons.star,
        title: _items[index].title,
        description: _items[index].description,
        color: AppColors.primary,
        onTap: () => _onTap(_items[index]),
      );
    },
  );
}
```

### Confirmation Flow

```dart
Future<void> _deleteItem() async {
  final confirmed = await CustomDialog.showConfirmation(
    context: context,
    title: 'Delete Item',
    message: 'This action cannot be undone',
    confirmColor: AppColors.error,
  );
  
  if (!confirmed) return;
  
  CustomDialog.showLoading(context: context);
  
  try {
    await api.deleteItem();
    CustomDialog.hideLoading(context);
    await CustomDialog.showSuccess(
      context: context,
      title: 'Deleted',
      message: 'Item deleted successfully',
    );
  } catch (e) {
    CustomDialog.hideLoading(context);
    await CustomDialog.showError(
      context: context,
      title: 'Error',
      message: e.toString(),
    );
  }
}
```

### Search Screen

```dart
Scaffold(
  appBar: SearchAppBar(
    onChanged: (query) {
      setState(() => _searchQuery = query);
      _performSearch(query);
    },
  ),
  body: _buildResults(),
)
```

## 💡 Tips & Tricks

### Consistent Spacing

```dart
// Use consistent spacing
SizedBox(height: 8)   // Small
SizedBox(height: 16)  // Medium
SizedBox(height: 24)  // Large
SizedBox(height: 32)  // Extra large
```

### Color Usage

```dart
// Always use AppColors
CustomButton(
  backgroundColor: AppColors.primary,
  // NOT: backgroundColor: Colors.blue,
)
```

### Loading States

```dart
// Always show loading state
CustomButton(
  text: 'Submit',
  onPressed: _isLoading ? null : _submit,
  isLoading: _isLoading,
)
```

### Error Handling

```dart
// Always handle errors
try {
  await operation();
  await CustomDialog.showSuccess(...);
} catch (e) {
  await CustomDialog.showError(
    context: context,
    title: 'Error',
    message: e.toString(),
  );
}
```

## 🎨 Customization Examples

### Custom Button

```dart
CustomButton(
  text: 'Custom',
  onPressed: () {},
  backgroundColor: Colors.purple,
  textColor: Colors.white,
  borderRadius: 20,
  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
)
```

### Custom Card

```dart
CustomCard(
  padding: EdgeInsets.all(24),
  margin: EdgeInsets.all(16),
  color: Colors.blue.shade50,
  elevation: 4,
  borderRadius: BorderRadius.circular(20),
  child: YourContent(),
)
```

### Custom Badge

```dart
CustomBadge(
  text: 'Custom',
  backgroundColor: Colors.orange,
  textColor: Colors.white,
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  fontSize: 14,
)
```

## ✅ Checklist

When building a screen:

- [ ] Use CustomAppBar for app bar
- [ ] Use CustomButton for buttons
- [ ] Use CustomTextField for inputs
- [ ] Show loading state with CustomLoader
- [ ] Show empty state with EmptyState
- [ ] Handle errors with ErrorState
- [ ] Use CustomDialog for confirmations
- [ ] Use CustomCard for content cards
- [ ] Use CustomBadge for status/counts
- [ ] Import from widgets.dart

## 🚀 View Showcase

To see all components in action:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => WidgetShowcaseScreen(),
  ),
);
```

## 📖 Full Documentation

See `FEATURE_6_IMPLEMENTATION.md` for complete documentation.

---

**Happy Building!** 🎉

