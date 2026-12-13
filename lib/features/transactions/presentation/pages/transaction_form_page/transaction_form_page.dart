import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_text_input_formatter/number_text_input_formatter.dart';
import 'package:trackpense/core/config/app_config.dart';
import 'package:trackpense/core/extensions/datetime_extensions.dart';
import 'package:trackpense/core/extensions/double_extensions.dart';
import 'package:trackpense/core/extensions/string_extensions.dart';
import 'package:trackpense/core/theme/app_colors.dart';
import 'package:trackpense/core/utils/validators/amount_validator.dart';
import 'package:trackpense/core/utils/validators/description_validator.dart';
import 'package:trackpense/core/widgets/common/inputs/app_text_field.dart';
import 'package:trackpense/features/transactions/domain/entities/transaction.dart';
import 'package:trackpense/features/transactions/presentation/blocs/transaction_bloc.dart';

class TransactionFormPage extends StatefulWidget {
  const TransactionFormPage({super.key, this.transaction});

  final Transaction? transaction;

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  static const _sectionGap = SizedBox(height: 22);
  static const _labelGap = SizedBox(height: 8);

  final _formKey = GlobalKey<FormState>();
  late final TransactionBloc _transactionBloc;
  late final TextEditingController descriptionController;
  late final TextEditingController amountController;
  late final TextEditingController notesController;
  late final ValueNotifier<DateTime> dateTimeNotifier;
  late final NumberTextInputFormatter amountFormatter;
  late bool isExpense = true;

  @override
  void initState() {
    super.initState();
    _transactionBloc = context.read<TransactionBloc>();
    descriptionController = TextEditingController();
    amountController = TextEditingController();
    notesController = TextEditingController();
    dateTimeNotifier = ValueNotifier(DateTime.now());

    amountFormatter = NumberTextInputFormatter(
      decimalDigits: 2,
      groupDigits: 3,
    );

    if (widget.transaction != null) {
      descriptionController.text = widget.transaction!.description;
      amountController.text = widget.transaction!.amount.toCommaString();
      isExpense = widget.transaction!.isExpense;
      dateTimeNotifier.value = widget.transaction!.dateTime;
      notesController.text = widget.transaction!.notes ?? '';
    }
  }

  @override
  void dispose() {
    descriptionController.dispose();
    amountController.dispose();
    notesController.dispose();
    dateTimeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCreate = widget.transaction == null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.card,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.grey700),
        title: Text(
          '${isCreate ? 'Create' : 'Edit'} Transaction',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: AppColors.divider),
        ),
      ),
      bottomNavigationBar: _buildActionBar(),
      body: BlocListener<TransactionBloc, TransactionState>(
        listener: (context, state) {
          if (state is TransactionReadyState) {
            context.pop();
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: SizedBox(
                width: double.infinity,
                child: Card(
                  margin: EdgeInsets.zero,
                  color: AppColors.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: AppColors.divider),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Description
                          _sectionLabel('Description'),
                          AppTextFormField(
                            controller: descriptionController,
                            showTextLengthCounter: true,
                            autovalidateMode: AutovalidateMode.onUserInteraction,
                            validator: DescriptionValidator.validate,
                          ),
                          _sectionGap,

                          // Amount
                          _sectionLabel('Amount'),
                          AppTextFormField(
                            controller: amountController,
                            hintText: '0.00',
                            keyboardType: TextInputType.number,
                            inputFormatters: [amountFormatter],
                            validator: AmountValidator.validate,
                          ),
                          _sectionGap,

                          // Type
                          _sectionLabel('Type'),
                          _buildTypeSelector(),
                          _sectionGap,

                          // Date & Time
                          _buildDateTimeRow(),
                          _sectionGap,

                          // Notes
                          _sectionLabel('Notes'),
                          AppTextFormField(
                            controller: notesController,
                            minLines: 4,
                            maxLines: 8,
                            hintText: 'Enter your text here...',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.grey700),
    );
  }

  Widget _buildTypeSelector() {
    return Row(
      children: [
        Expanded(child: _buildTypeCard(expense: false)),
        const SizedBox(width: 12),
        Expanded(child: _buildTypeCard(expense: true)),
      ],
    );
  }

  Widget _buildTypeCard({required bool expense}) {
    final selected = isExpense == expense;
    final accent = expense ? AppColors.expense : AppColors.incomeDark;

    return GestureDetector(
      onTap: () => setState(() => isExpense = expense),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 54,
        decoration: BoxDecoration(
          color: selected ? (expense ? AppColors.expenseLight : AppColors.incomeLight) : AppColors.card,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected ? (expense ? AppColors.expense : AppColors.income) : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.12),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              expense ? Icons.trending_down : Icons.trending_up,
              size: 20,
              color: selected ? accent : AppColors.textSecondary,
            ),
            const SizedBox(width: 8),
            Text(
              expense ? 'Expense' : 'Income',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: selected ? accent : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeRow() {
    return ValueListenableBuilder<DateTime>(
      valueListenable: dateTimeNotifier,
      builder: (context, value, _) {
        final editable = DateTime.now().difference(value).inDays <= AppConfig.transactionEditWindowDays;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildDateTimeField(
                label: 'Date',
                value: value.format(format: 'MMM d, yyyy'),
                icon: Icons.calendar_month_outlined,
                onTap: editable ? _pickDate : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDateTimeField(
                label: 'Time',
                value: value.format(format: 'hh:mm a'),
                icon: Icons.access_time_outlined,
                onTap: editable ? _pickTime : null,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateTimeField({
    required String label,
    required String value,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _sectionLabel(label),
        _labelGap,
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (onTap != null) Icon(icon, size: 16, color: AppColors.textHint),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: dateTimeNotifier.value,
      firstDate: DateTime.now().subtract(const Duration(days: AppConfig.transactionEditWindowDays)),
      lastDate: DateTime.now(),
    );

    if (selectedDate != null) {
      dateTimeNotifier.value = dateTimeNotifier.value.copyWith(
        year: selectedDate.year,
        month: selectedDate.month,
        day: selectedDate.day,
      );
    }
  }

  Future<void> _pickTime() async {
    final selectedTime = await showTimePicker(
      context: context,
      initialEntryMode: TimePickerEntryMode.input,
      initialTime: TimeOfDay.fromDateTime(dateTimeNotifier.value),
    );

    if (selectedTime != null) {
      dateTimeNotifier.value = dateTimeNotifier.value.copyWith(
        hour: selectedTime.hour,
        minute: selectedTime.minute,
        second: 0,
        millisecond: 0,
        microsecond: 0,
      );
    }
  }

  Widget _buildActionBar() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(child: _buildCancelButton()),
            const SizedBox(width: 12),
            Expanded(child: _buildSaveButton()),
          ],
        ),
      ),
    );
  }

  Widget _buildCancelButton() {
    return OutlinedButton(
      onPressed: () => Navigator.pop(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        minimumSize: const Size(0, 46),
      ),
      child: const Text('Cancel'),
    );
  }

  Widget _buildSaveButton() {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _submitForm,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.card,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          minimumSize: const Size(0, 46),
        ),
        child: const Text('Save'),
      ),
    );
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    final amount = amountController.text.toCleanDouble();
    final transaction = Transaction(
      uuid: widget.transaction?.uuid ?? AppConfig.uuid.v4(),
      description: descriptionController.text,
      amount: amount,
      isExpense: isExpense,
      dateTime: dateTimeNotifier.value,
      notes: notesController.text.isEmpty ? null : notesController.text,
    );

    if (widget.transaction == null) {
      _transactionBloc.add(TransactionCreateEvent(transaction));
    } else {
      _transactionBloc.add(TransactionUpdateEvent(transaction));
    }
  }
}
