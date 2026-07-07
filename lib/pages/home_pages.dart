import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive/hive.dart';
import 'package:qaydx/pages/add_page.dart';

import '../models/account_model.dart';
import '../utils/platform_icons.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<AccountModel> accounts = [];
  List<AccountModel> filteredAccounts = [];
  List<bool> passwordVisible = [];
  final Box<AccountModel> accountBox = Hive.box<AccountModel>('accounts');

  @override
  void initState() {
    super.initState();

    accounts = accountBox.values.toList();
    filteredAccounts = List.from(accounts);

    passwordVisible = List.generate(
      accounts.length,
          (_) => false,
    );
  }

  void copyText(String text, String title) {
    if (text.trim().isEmpty) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("$title mavjud emas"),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    Clipboard.setData(ClipboardData(text: text));

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("✅ $title nusxalandi"),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void searchAccounts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredAccounts = List.from(accounts);
      } else {
        filteredAccounts = accounts.where((account) {
          return account.platforma
              .toLowerCase()
              .contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  // ---------------- Premium dizayn uchun yordamchi funksiyalar ----------------

  Color _getPlatformColor(String platform) {
    switch (platform.toLowerCase()) {
      case 'instagram':
        return const Color(0xFFE1306C);
      case 'telegram':
        return const Color(0xFF29B6F6);
      case 'wk':
      case 'vk':
        return const Color(0xFF4C75A3);
      case 'facebook':
        return const Color(0xFF1877F2);
      default:
        return const Color(0xFF6366F1);
    }
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    VoidCallback? onCopy,
    VoidCallback? onToggleVisibility,
    bool? isVisible,
  }) {
    final bool hasValue = value.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: const Color(0xFF6366F1)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "$label  ",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text: hasValue ? value : "—",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: hasValue ? Colors.black87 : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onToggleVisibility != null)
            IconButton(
              splashRadius: 18,
              onPressed: onToggleVisibility,
              icon: Icon(
                isVisible == true ? Icons.visibility_off : Icons.visibility,
                size: 18,
                color: Colors.grey.shade600,
              ),
            ),
          if (onCopy != null && hasValue)
            IconButton(
              splashRadius: 18,
              onPressed: onCopy,
              icon: Icon(Icons.copy_rounded, size: 16, color: Colors.grey.shade600),
            ),
        ],
      ),
    );
  }

  Widget _appBarIconButton({
    required IconData icon,
    required VoidCallback onTap,
    bool highlighted = false,
  }) {
    return Material(
      color: highlighted
          ? const Color(0xFF6366F1)
          : Colors.white.withOpacity(0.06),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 18, color: color),
        ),
      ),
    );
  }

  // ---------------- Build ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0B1120), Color(0xFF141C2E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF818CF8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(13),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF6366F1).withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "QaydX",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  _appBarIconButton(
                    icon: Icons.add,
                    highlighted: true,
                    onTap: () async {
                      final AccountModel? newAccount = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddPage(),
                        ),
                      );

                      if (newAccount != null) {
                        await accountBox.add(newAccount);

                        setState(() {
                          accounts = accountBox.values.toList();
                          filteredAccounts = List.from(accounts);
                          passwordVisible = List.generate(
                            accounts.length,
                                (_) => false,
                          );
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // ---------------- Premium Body ----------------

      body: Column(
        children: [
          Expanded(
            child: filteredAccounts.isEmpty
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    accounts.isEmpty
                        ? Icons.inbox_outlined
                        : Icons.search_off,
                    size: 56,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    accounts.isEmpty
                        ? "Hali akkaunt qo'shilmagan"
                        : "Hech narsa topilmadi",
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              itemCount: filteredAccounts.length,
              itemBuilder: (context, index) {
                final account = filteredAccounts[index];
                final actualIndex = accounts.indexOf(account);
                final platformColor = _getPlatformColor(account.platforma);

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: platformColor.withOpacity(0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ---- Header ----
                        Container(
                          padding:
                          const EdgeInsets.fromLTRB(16, 14, 8, 14),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                platformColor.withOpacity(0.10),
                                platformColor.withOpacity(0.02),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(9),
                                    decoration: BoxDecoration(
                                      color: platformColor,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: platformColor
                                              .withOpacity(0.4),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: FaIcon(
                                      getPlatformIcon(account.platforma),
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    account.platforma,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _actionButton(
                                    icon: Icons.edit_outlined,
                                    color: Colors.indigo,
                                    onTap: () async {
                                      final updatedAccount =
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => AddPage(
                                            account: account,
                                          ),
                                        ),
                                      );

                                      if (updatedAccount != null) {
                                        await accountBox.putAt(
                                            actualIndex, updatedAccount);
                                        setState(() {
                                          accounts =
                                              accountBox.values.toList();
                                          filteredAccounts =
                                              List.from(accounts);
                                          passwordVisible =
                                              List.generate(
                                                  accounts.length,
                                                      (_) => false);
                                        });
                                      }
                                    },
                                  ),
                                  const SizedBox(width: 6),
                                  _actionButton(
                                    icon: Icons.delete_outline,
                                    color: Colors.redAccent,
                                    onTap: () async {
                                      await accountBox.deleteAt(actualIndex);
                                      setState(() {
                                        accounts =
                                            accountBox.values.toList();
                                        filteredAccounts =
                                            List.from(accounts);
                                        passwordVisible = List.generate(
                                            accounts.length,
                                                (_) => false);
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // ---- Ma'lumotlar ----
                        Padding(
                          padding:
                          const EdgeInsets.fromLTRB(16, 6, 10, 14),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              _buildInfoRow(
                                icon: Icons.person_outline,
                                label: "Login:",
                                value: account.login ?? "",
                                onCopy: () => copyText(
                                    account.login ?? "", "Login"),
                              ),
                              _buildInfoRow(
                                icon: Icons.lock_outline,
                                label: "Parol:",
                                value: passwordVisible[actualIndex]
                                    ? (account.parol ?? "")
                                    : "•••••••••",
                                isVisible: passwordVisible[actualIndex],
                                onToggleVisibility: () {
                                  setState(() {
                                    passwordVisible[actualIndex] =
                                    !passwordVisible[actualIndex];
                                  });
                                },
                                onCopy: () => copyText(
                                    account.parol ?? "", "Parol"),
                              ),
                              _buildInfoRow(
                                icon: Icons.phone_outlined,
                                label: "Telefon:",
                                value: account.telefon ?? "",
                                onCopy: () => copyText(
                                    account.telefon ?? "", "Telefon"),
                              ),
                              _buildInfoRow(
                                icon: Icons.email_outlined,
                                label: "Email:",
                                value: account.email ?? "",
                                onCopy: () => copyText(
                                    account.email ?? "", "Email"),
                              ),
                              _buildInfoRow(
                                icon: Icons.notes_outlined,
                                label: "Izoh:",
                                value: account.izoh ?? "",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}