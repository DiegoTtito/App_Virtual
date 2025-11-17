import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/profile/presentation/providers/providers.dart';
import 'package:app_vcr/features/profile/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileDataWidget extends ConsumerStatefulWidget {
  const ProfileDataWidget({super.key});

  @override
  ConsumerState<ProfileDataWidget> createState() => _ProfileDataWidgetState();
}

class _ProfileDataWidgetState extends ConsumerState<ProfileDataWidget> {
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController nroDocumentController;

  @override
  void initState() {
    super.initState();

    final user = ref.read(authProvider).user!;
    usernameController = TextEditingController(text: user.username);
    emailController = TextEditingController(text: user.email);
    phoneController = TextEditingController(text: user.phone);
    nroDocumentController = TextEditingController(text: user.nroDocument);
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nroDocumentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;
    final isEditing = ref.watch(profileFormProvider).isEditing;
    final user = ref.read(authProvider).user!;
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: size.height * 0.02),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () {
                ref
                    .read(profileFormProvider.notifier)
                    .onToggleEditData(!isEditing);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.edit_outlined,
                    color:
                        isEditing ? ColorsCustom.colorPromolider : Colors.grey,
                  ),
                  Text(
                    'Editar Perfil',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyLarge!.copyWith(
                      color: isEditing
                          ? ColorsCustom.colorPromolider
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: size.height * 0.01),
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
                  ProfileDataTextFormFieldWidget(
                    readOnly: true,
                    label: ' Usuario',
                    dataIcon: Icons.person_outline,
                    controller: usernameController,
                    textContainerColor: Colors.grey[200],
                  ),
                  SizedBox(height: size.height * 0.02),
                  ProfileDataTextFormFieldWidget(
                    readOnly: true,
                    label: ' Correo',
                    dataIcon: Icons.email_outlined,
                    controller: emailController,
                    textContainerColor: Colors.grey[200],
                  ),
                  SizedBox(height: size.height * 0.02),
                  ProfileDataTextFormFieldWidget(
                    readOnly: !isEditing,
                    label: ' Teléfono',
                    dataIcon: Icons.phone_outlined,
                    controller: phoneController,
                    textContainerColor:
                        isEditing ? Colors.white : Colors.grey[200],
                  ),
                  SizedBox(height: size.height * 0.02),
                  ProfileDataTextFormFieldWidget(
                    readOnly: !isEditing,
                    label: ' DNI',
                    dataIcon: Icons.credit_card_outlined,
                    controller: nroDocumentController,
                    textContainerColor:
                        isEditing ? Colors.white : Colors.grey[200],
                  ),
                  if (isEditing)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CustomFilledButton(
                            radio: 10,
                            onPressed: () {
                              if (validateIsNumber(nroDocumentController.text,
                                  phoneController.text, context)) {
                                ref.read(authProvider.notifier).updateUser({
                                  "name": usernameController.text,
                                  "nro_document": nroDocumentController.text,
                                  "id_document_type": user
                                      .idDocumentType, // Asumiendo que este valor no cambia
                                  "phone": phoneController.text,
                                  "email": emailController.text,
                                }).then((value) => {
                                      if (value)
                                        {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Datos actualizados correctamente'),
                                              backgroundColor: Colors.green,
                                            ),
                                          ),
                                        }
                                      else
                                        {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                  'Error al actualizar los datos'),
                                              backgroundColor: Colors.red,
                                            ),
                                          ),
                                        }
                                    });
                                ref
                                    .read(profileFormProvider.notifier)
                                    .onToggleEditData(!isEditing);
                              }
                            },
                            text: 'Guardar',
                          ),
                          CustomOutlinedButton(
                            onPressed: () {
                              ref
                                  .read(profileFormProvider.notifier)
                                  .onToggleEditData(!isEditing);
                            },
                            radio: 10,
                            text: 'Cancelar',
                          ),
                        ],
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

  bool validateIsNumber(
      String nroDocument, String phone, BuildContext context) {
    if (nroDocument.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Los campos no pueden estar vacíos'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
    if (!isNumeric(nroDocument) || !isNumeric(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Los campos deben ser numéricos'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
    return true;
  }

  bool isNumeric(String s) {
    return double.tryParse(s) != null;
  }
}
