import 'package:app_vcr/config/helper/show_alert.dart';
import 'package:flutter/material.dart';
import 'package:app_vcr/config/config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginWidget extends ConsumerStatefulWidget {
  const LoginWidget({super.key});

  @override
  _LoginWidgetState createState() => _LoginWidgetState();
}

class _LoginWidgetState extends ConsumerState<LoginWidget> {
  bool _isTermsAccepted = false;
  //Agregado para determinar su estado
  bool _obscureText = true;

  Future<void> _launchURL() async {
    final Uri url =
        Uri.parse('https://crm.promolider.org/terms-and-conditions');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      // Maneja el caso donde la URL no puede ser lanzada
      print('No se pudo abrir $url');
      CustomDialogs().showSnackbar(
          context, 'No se pudo abrir la página de términos y condiciones');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final loginForm = ref.watch(loginFormProvider);
    ref.listen(authProvider, (previous, next) {
      if (next.errorMessage.isEmpty) return;
      CustomDialogs().showSnackbar(context, next.errorMessage);
    });

    return Column(
      children: [
        CustomTextFormField(
          onChanged: ref.read(loginFormProvider.notifier).onUsernameChange,
          errorMessage:
              loginForm.isFormPosted ? loginForm.username.errorMessage : null,
          keyboardType: TextInputType.text,
          label: 'Usuario',
          style: subtitleLoginStyle().copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: size.height * 0.05),
        CustomTextFormField(
          obscureText: _obscureText,
          onChanged: ref.read(loginFormProvider.notifier).onPasswordChange,
          errorMessage:
              loginForm.isFormPosted ? loginForm.password.errorMessage : null,
          label: 'Contraseña',
          style: subtitleLoginStyle().copyWith(fontWeight: FontWeight.bold),
          //Icono del ojo
          suffixIcon: GestureDetector(
            onTap: (){
              setState(() {
                _obscureText = !_obscureText;
              });
            },
            child: Container(
              height: size.height*0.5,
              child: Icon(
                _obscureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.white,
              ),
            ),
          ),
        ),


        SizedBox(height: size.height * 0.04),
        Row(
          children: [
            Checkbox(
              value: _isTermsAccepted,
              onChanged: (value) {
                setState(() {
                  _isTermsAccepted = value ?? false;
                });
              },
            ),
            Expanded(
              child: GestureDetector(
                onTap: _launchURL,
                child: Text(
                  'ACEPTAR TÉRMINOS Y CONDICIONES',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          width: size.width * 1,
          height: size.height * 0.05,
          child: loginForm.isPosting
              ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
              : CustomFilledButton(
                  buttonColor: ColorsCustom.colorPromolider,
                  text: "Ingresar",
                  onPressed: _isTermsAccepted
                      ? () {
                          ref
                              .read(loginFormProvider.notifier)
                              .onFormSubmit()
                              .then((value) {
                            if (value == false) {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text("Error de Autenticación"),
                                    content: const Text(
                                        "Usuario o contraseña incorrectos."),
                                    actions: <Widget>[
                                      TextButton(
                                        child: const Text("Cerrar"),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                          });
                        }
                      : null,
                ),
        ),
        SizedBox(height: size.height * 0.05),
        CustomTextButton(
          text: '¿Has olvidado tu contraseña?',
          style: subtitleLoginStyle(),
          buttonColor: ColorsCustom.colorPromolider,
        ),
      ],
    );
  }
}
