import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_8/ResultPage.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});
  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  
  final _formKey = GlobalKey<FormState>();
  
  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();
  
  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    super.dispose();
  }

  
  
  void submitForm() {
    if (_formKey.currentState!.validate()) {
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Успешно зарегистрировано')),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(
            name: nameController.text,
            surname: surnameController.text,
            phone: phoneController.text,
            email: emailController.text,
            login: loginController.text,
          ),
        ),
      );
      }
      }  
    
    @override
   Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(title: Text('pегистрация'),),
    body: SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Form(key:_formKey,
      child: Column(
        children: [
         buildTextField(controller: nameController, 
        label: "Имя", validator: (value){
            if(value==null||value.isEmpty){
              return 'Введите имя';
         }
         
            if(!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
              return 'только буквы';
            }
            return null;
          },
           ),
          buildTextField(controller: surnameController, label: 'фамилия', validator: (value){
            if(value==null||value.isEmpty){
              return 'введите фамилию';
            }
              if(!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
              return 'только буквы';
          }
          return null;
          },
          ),
           buildTextField(controller: phoneController, label: 'телефон', 
           keyboardType: TextInputType.phone,
           validator: (value){
            if(value==null||value.isEmpty){
              return 'Введите номер телефона';
            }
              if(!RegExp(r'^\+?[0-9]+$').hasMatch(value)){
              return 'только цифры и +';
          }
          return null;
          },
          ),
           buildTextField(controller: emailController, label: 'email', 
           keyboardType: TextInputType.emailAddress,
           validator: (value){
            if(value==null||value.isEmpty){
              return 'введите имейл ';
            }
             if (!value.contains('@')){
              return 'имейл должен содержать @';
          }
          return null;
          },
          ),
            buildTextField(controller: loginController, label: 'логин', 
           keyboardType: TextInputType.emailAddress,
           validator: (value){
            if(value==null||value.isEmpty){
              return 'Введите логин';
            }
              if(!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
              return 'только латинские буквы';
          }
          return null;
          },
          ),
            buildTextField(controller: passwordController, label: 'пароль', 
           keyboardType: TextInputType.emailAddress,
           validator: (value){
            if(value==null||value.isEmpty){
              return 'Введите пароль';
            }
       if(value.length<6){
        return 'минимум 6 символов';
            
       }
          
          return null;
          },
          ),
          buildTextField(controller: repeatPasswordController , 
          label: 'повтор пароль', 
           validator: (value){
            if(value == null||value.isEmpty){
              return 'повторите пароль';
            }
       if(value!= passwordController.text){
        return 'пароль не совпадает';
       }
          
          return null;
          },
          ),
          SizedBox(height: 25,),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: submitForm, 
              child: Text("Зарегистрироваться"),
              ),
          )
        ],
      ),),
    ),
   );
  }
   Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}
