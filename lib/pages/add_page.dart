import 'package:flutter/material.dart';
import '../models/account_model.dart';

class AddPage extends StatefulWidget {
  final AccountModel? account;

  const AddPage({
    super.key,
    this.account
});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
 final TextEditingController platformaController=TextEditingController();
 final TextEditingController loginController=TextEditingController();
 final TextEditingController parolController=TextEditingController();
 final TextEditingController telefonController=TextEditingController();
 final  TextEditingController emailController=TextEditingController();
 final  TextEditingController izohController=TextEditingController();

 @override
 void initState() {
   super.initState();

   if (widget.account != null) {
     platformaController.text = widget.account!.platforma;
     loginController.text = widget.account!.login ?? "";
     parolController.text = widget.account!.parol ?? "";
     telefonController.text = widget.account!.telefon ?? "";
     emailController.text = widget.account!.email ?? "";
     izohController.text = widget.account!.izoh ?? "";
   }
 }


 @override
 void dispose() {
   platformaController.dispose();
   loginController.dispose();
   parolController.dispose();
   telefonController.dispose();
   emailController.dispose();
   izohController.dispose();
   super.dispose();
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        title: Text(
          "Ma'lumotlarni kiriting",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ilova nomi
              SizedBox(height: 15),
              TextField(
                controller: platformaController,
                decoration: InputDecoration(
                  labelText: "Platforma",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              // login
              TextField(
                controller: loginController,
                decoration: InputDecoration(
                  labelText: "Loginni kiriting",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              //parol
              TextField(
                controller: parolController,
                decoration: InputDecoration(
                  labelText: "Parolni kiriting",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              // telefon raqam
              TextField(
                controller: telefonController,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                  prefixText: "+998",
                  labelText: "Telefon",

                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              //email
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Emailni kiriting",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 30),

              // izoh
              TextField(
                controller: izohController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: "Izoh kiriting",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  AccountModel account=AccountModel(platforma: platformaController.text,
                  login: loginController.text,
                    parol: parolController.text,
                    telefon: telefonController.text,
                    email: emailController.text,
                    izoh: izohController.text,
                  );
                  Navigator.pop(context,account);
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.indigo),
                ),
                child: Text(
                  "Saqlash",
                  style: TextStyle(color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
