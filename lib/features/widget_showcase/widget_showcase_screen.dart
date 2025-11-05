import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_card.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/custom_dialog.dart';
import '../../core/widgets/custom_loader.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/custom_badge.dart';

/// Widget showcase screen to demonstrate all reusable components
class WidgetShowcaseScreen extends StatefulWidget {
  const WidgetShowcaseScreen({super.key});

  @override
  State<WidgetShowcaseScreen> createState() => _WidgetShowcaseScreenState();
}

class _WidgetShowcaseScreenState extends State<WidgetShowcaseScreen> {
  final _textController = TextEditingController();
  bool _switchValue = false;
  int _notificationCount = 5;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Showcase'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Buttons', _buildButtons()),
          _buildSection('Text Fields', _buildTextFields()),
          _buildSection('Cards', _buildCards()),
          _buildSection('Badges', _buildBadges()),
          _buildSection('Dialogs', _buildDialogs()),
          _buildSection('Loaders', _buildLoaders()),
          _buildSection('Empty States', _buildEmptyStates()),
        ],
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
          ),
        ),
        child,
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomButton(
          text: 'Primary Button',
          onPressed: () {},
        ),
        const SizedBox(height: 12),
        CustomButton(
          text: 'Outlined Button',
          onPressed: () {},
          isOutlined: true,
        ),
        const SizedBox(height: 12),
        CustomButton(
          text: 'Loading Button',
          onPressed: () {},
          isLoading: true,
        ),
        const SizedBox(height: 12),
        CustomButton(
          text: 'Button with Icon',
          onPressed: () {},
          icon: Icons.send,
        ),
        const SizedBox(height: 12),
        CustomButton(
          text: 'Custom Color',
          onPressed: () {},
          backgroundColor: AppColors.success,
        ),
      ],
    );
  }

  Widget _buildTextFields() {
    return Column(
      children: [
        CustomTextField(
          controller: _textController,
          label: 'Email',
          hint: 'Enter your email',
          prefixIcon: Icons.email,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: _textController,
          label: 'Password',
          hint: 'Enter your password',
          prefixIcon: Icons.lock,
          isPassword: true,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          controller: _textController,
          label: 'Search',
          hint: 'Search...',
          prefixIcon: Icons.search,
          suffixIcon: Icons.clear,
        ),
      ],
    );
  }

  Widget _buildCards() {
    return Column(
      children: [
        CustomCard(
          child: const Text('Basic Card'),
        ),
        FeatureCard(
          icon: Icons.star,
          title: 'Feature Card',
          description: 'This is a feature card with icon',
          color: AppColors.primary,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        InfoCard.success(
          title: 'Success',
          message: 'Operation completed successfully',
        ),
        const SizedBox(height: 12),
        InfoCard.error(
          title: 'Error',
          message: 'Something went wrong',
        ),
        const SizedBox(height: 12),
        InfoCard.warning(
          title: 'Warning',
          message: 'Please be careful',
          actionLabel: 'OK',
          onActionPressed: () {},
        ),
        const SizedBox(height: 12),
        InfoCard.info(
          title: 'Info',
          message: 'Here is some information',
        ),
      ],
    );
  }

  Widget _buildBadges() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        const CustomBadge(text: 'Default'),
        CustomBadge.primary('Primary'),
        CustomBadge.success('Success'),
        CustomBadge.error('Error'),
        CustomBadge.warning('Warning'),
        CustomBadge.info('Info'),
        NotificationBadge(
          count: _notificationCount,
          child: IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              setState(() => _notificationCount++);
            },
          ),
        ),
        const StatusBadge(status: 'Active', isActive: true),
        const StatusBadge(status: 'Inactive', isActive: false),
      ],
    );
  }

  Widget _buildDialogs() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () async {
            final result = await CustomDialog.showConfirmation(
              context: context,
              title: 'Confirm Action',
              message: 'Are you sure you want to proceed?',
            );
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Result: $result')),
              );
            }
          },
          child: const Text('Show Confirmation Dialog'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            CustomDialog.showSuccess(
              context: context,
              title: 'Success',
              message: 'Operation completed successfully!',
            );
          },
          child: const Text('Show Success Dialog'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            CustomDialog.showError(
              context: context,
              title: 'Error',
              message: 'Something went wrong!',
            );
          },
          child: const Text('Show Error Dialog'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () async {
            final result = await CustomDialog.showInput(
              context: context,
              title: 'Enter Name',
              hint: 'Your name',
            );
            if (mounted && result != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('You entered: $result')),
              );
            }
          },
          child: const Text('Show Input Dialog'),
        ),
      ],
    );
  }

  Widget _buildLoaders() {
    return const Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CustomLoader(size: 30),
            CustomLoader(size: 40, color: AppColors.success),
            CustomLoader(size: 50, color: AppColors.error),
          ],
        ),
        SizedBox(height: 16),
        CustomLinearProgress(value: 0.7),
        SizedBox(height: 16),
        CardLoader(height: 100),
      ],
    );
  }

  Widget _buildEmptyStates() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: EmptyState.noData(
            message: 'No data available',
            actionLabel: 'Refresh',
            onActionPressed: () {},
          ),
        ),
        const Divider(),
        SizedBox(
          height: 200,
          child: EmptyState.noResults(),
        ),
        const Divider(),
        SizedBox(
          height: 200,
          child: EmptyState.error(
            onActionPressed: () {},
          ),
        ),
      ],
    );
  }
}

