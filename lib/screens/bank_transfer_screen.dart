import 'package:flutter/material.dart';

class BankTransferScreen extends StatefulWidget {
  const BankTransferScreen({super.key});

  @override
  State<BankTransferScreen> createState() => _BankTransferScreenState();
}

class _BankTransferScreenState extends State<BankTransferScreen> {
  bool saveAsBeneficiary = false;
  final TextEditingController _routingController = TextEditingController();
  final TextEditingController _accountController = TextEditingController();
  bool _showButton = false;

  @override
  void initState() {
    super.initState();
    _routingController.addListener(_onFieldsChanged);
    _accountController.addListener(_onFieldsChanged);
  }

  void _onFieldsChanged() {
    final shouldShow = _accountController.text.trim().isNotEmpty;
    if (shouldShow != _showButton) {
      setState(() => _showButton = shouldShow);
    }
  }

  @override
  void dispose() {
    _routingController.removeListener(_onFieldsChanged);
    _accountController.removeListener(_onFieldsChanged);
    _routingController.dispose();
    _accountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.8),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFF1E293B), size: 32),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Bank Transfer',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      bottomNavigationBar: _showButton ? _buildFooterButton() : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _buildSearchBar(),
            const SizedBox(height: 24),
            _buildQuickActions(),
            const SizedBox(height: 32),
            _buildPopularBanksHeader(),
            const SizedBox(height: 16),
            _buildPopularBanksGrid(),
            const SizedBox(height: 32),
            _buildTransferForm(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        decoration: InputDecoration(
          icon: const Icon(Icons.search, color: Color(0xFF94A3B8), size: 20),
          hintText: 'Search bank name',
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.add_circle_outline,
            label: 'Add Bank A/C',
            isPrimary: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionButton(
            icon: Icons.sync_alt,
            label: 'Self Transfer',
            isPrimary: false,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({required IconData icon, required String label, required bool isPrimary}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: isPrimary ? const Color(0xFFEFF6FF) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPrimary ? const Color(0xFFDBEAFE) : const Color(0xFFF1F5F9),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: isPrimary ? const Color(0xFF1D4ED8) : const Color(0xFF334155)),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isPrimary ? const Color(0xFF1D4ED8) : const Color(0xFF334155),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularBanksHeader() {
    return Text(
      'POPULAR BANKS',
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF94A3B8),
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildPopularBanksGrid() {
    final List<Map<String, dynamic>> banks = [
      {'name': 'SBI', 'icon': Icons.account_balance, 'color': Color(0xFF1D4ED8)},
      {'name': 'HDFC', 'icon': Icons.domain, 'color': Color(0xFF1E3A8A)},
      {'name': 'ICICI', 'icon': Icons.account_balance_wallet, 'color': Color(0xFFEA580C)},
      {'name': 'Axis', 'icon': Icons.payments, 'color': Color(0xFFB91C1C)},
      {'name': 'Union', 'icon': Icons.store, 'color': Color(0xFF2563EB)},
      {'name': 'Karur Vysya', 'icon': Icons.corporate_fare, 'color': Color(0xFF16A34A)},
      {'name': 'More', 'icon': Icons.more_horiz, 'color': Color(0xFF64748B), 'isMore': true},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: banks.length,
      itemBuilder: (context, index) {
        final bank = banks[index];
        return Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: bank['isMore'] == true ? const Color(0xFFF8FAFC) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF1F5F9)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(bank['icon'] as IconData, color: bank['color'] as Color, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              bank['name'] as String,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF475569),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTransferForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInputField(label: 'Routing Number', hint: '000000000', keyboardType: TextInputType.number, controller: _routingController),
        const SizedBox(height: 20),
        _buildInputField(label: 'Account Number', hint: 'Enter account number', isPassword: true, controller: _accountController),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Save as beneficiary',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF334155),
                  ),
                ),
                Text(
                  'Add to your saved contacts for later',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
            Switch(
              value: saveAsBeneficiary,
              onChanged: (value) => setState(() => saveAsBeneficiary = value),
              activeColor: const Color(0xFF2563EB),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInputField({required String label, required String hint, TextInputType? keyboardType, bool isPassword = false, TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF334155),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
            contentPadding: const EdgeInsets.all(16),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Text(
          'Continue',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
