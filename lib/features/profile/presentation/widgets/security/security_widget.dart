import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_vcr/features/profile/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecurityWidget extends ConsumerStatefulWidget {
  const SecurityWidget({super.key});

  @override
  _SecurityWidgetState createState() => _SecurityWidgetState();
}

class _SecurityWidgetState extends ConsumerState<SecurityWidget> {
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _repeatNewPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _repeatNewPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: size.height * 0.02),
          Container(
            height: size.height * 0.6,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20.0),
                topRight: Radius.circular(20.0),
              ),
              color: ColorsCustom.skyBlue,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                children: [
                  CustomSecurityTextFormFieldWidget(
                    dataIcon: Icons.person_outline,
                    hint: 'Contraseña actual',
                    controller: _currentPasswordController,
                  ),
                  SizedBox(height: size.height * 0.02),
                  CustomSecurityTextFormFieldWidget(
                    hint: 'Contraseña nueva',
                    dataIcon: Icons.email_outlined,
                    controller: _newPasswordController,
                  ),
                  SizedBox(height: size.height * 0.02),
                  CustomSecurityTextFormFieldWidget(
                    hint: 'Repetir nueva contraseña',
                    dataIcon: Icons.phone_outlined,
                    controller: _repeatNewPasswordController,
                  ),
                  SizedBox(height: size.height * 0.02),
                  const Text(
                    'Mínimo 8 caracteres de largo, mayúsculas y símbolos',
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: size.height * 0.03),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    child: CustomFilledButton(
                      radio: 10,
                      onPressed: () {
                        if (validatePassword(
                          _currentPasswordController.text,
                          _newPasswordController.text,
                          _repeatNewPasswordController.text,
                        )) {
                          ref
                              .read(authProvider.notifier)
                              .updatePassword(
                                _currentPasswordController.text,
                                _newPasswordController.text,
                              )
                              .then((value) => {
                                    if (value == "Cambio de contraseña exitoso")
                                      {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(value),
                                            backgroundColor: Colors.green,
                                          ),
                                        ),
                                      }
                                    else if (value.isNotEmpty)
                                      {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(value),
                                            backgroundColor: Colors.red,
                                          ),
                                        ),
                                      }
                                    else
                                      {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Error al actualizar contraseña'),
                                            backgroundColor: Colors.red,
                                          ),
                                        ),
                                      }
                                  });
                        }
                      },
                      text: 'Cambiar Contraseña',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //show a notification in cases of error

  bool validatePassword(
      String currentPassword, String newPassword, String repeatNewPassword) {
    if (currentPassword == newPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La nueva contraseña no puede ser igual a la actual'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (newPassword != repeatNewPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Las nuevas contraseñas no coinciden'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (newPassword.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La contraseña debe tener al menos 8 caracteres'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (!newPassword.contains(RegExp(r'[0-9]'))) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La contraseña debe tener al menos un número'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    return true;
  }
}
