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
  List<bool> passwordVisible = [];
  final Box<AccountModel> accountBox = Hive.box<AccountModel>('accounts');

  @override
  void initState() {
    super.initState();

    accounts = accountBox.values.toList();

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.shield_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "QaydX",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: Material(
              color: const Color(0xFF1A2235),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  // Premium sahifasi keyin qilinadi
                },
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.workspace_premium_rounded,
                    color: Colors.amber,
                  ),
                ),
              ),
            ),
          ),

          Container(
            margin: const EdgeInsets.only(right: 16),
            child: Material(
              color: const Color(0xFF6366F1),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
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

                      passwordVisible = List.generate(
                        accounts.length,
                            (_) => false,
                      );
                    });
                  }
                },
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: accounts.length,
        itemBuilder: (context,index){
           return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          FaIcon(
                            getPlatformIcon(accounts[index].platforma),
                            color: Colors.indigo,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            accounts[index].platforma,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          IconButton(
                            onPressed: () async {
                              final AccountModel? updatedAccount = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AddPage(
                                    account: accounts[index],
                                  ),
                                ),
                              );

                              if (updatedAccount != null) {
                                await accountBox.putAt(index, updatedAccount);

                                setState(() {
                                  accounts = accountBox.values.toList();

                                  passwordVisible = List.generate(
                                    accounts.length,
                                        (_) => false,
                                  );
                                });
                              }
                            },
                            icon: const Icon(Icons.edit, color: Colors.blue),
                          ),
                          IconButton(
                            onPressed: () async {
                              await accountBox.deleteAt(index);

                              setState(() {
                                accounts = accountBox.values.toList();

                                passwordVisible = List.generate(
                                  accounts.length,
                                      (_) => false,
                                );
                              });
                            },
                            icon: const Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.person, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          "Login: ${accounts[index].login ?? ""}",
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          copyText(accounts[index].login ?? "", "Login");
                        },
                        icon: const Icon(Icons.copy, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.lock, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          passwordVisible[index]
                              ? "Parol: ${accounts[index].parol ?? ""}"
                              : "Parol: •••••••••",
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            passwordVisible[index] = !passwordVisible[index];
                          });
                        },
                        icon: Icon(
                          passwordVisible[index]
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          if ((accounts[index].parol ?? "").isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Parol mavjud emas"),
                                duration: Duration(seconds: 1),
                              ),
                            );
                            return;
                          }

                          Clipboard.setData(
                            ClipboardData(
                              text: accounts[index].parol!,
                            ),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("✅ Parol nusxalandi"),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.phone, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text("Telefon: ${accounts[index].telefon ?? ""}"),
                      IconButton(
                        onPressed: () {
                          copyText(accounts[index].telefon ?? "", "Telefon");
                        },
                        icon: const Icon(Icons.copy, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.email, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text("Email: ${accounts[index].email ?? ""}"),
                      ),
                      IconButton(
                        onPressed: () {
                          copyText(accounts[index].email ?? "", "Email");
                        },
                        icon: const Icon(Icons.copy, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.note, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text("Izoh: ${accounts[index].izoh ?? ""}"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
