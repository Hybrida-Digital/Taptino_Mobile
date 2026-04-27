import 'package:flutter/material.dart';
import '../../widgets/auth_button.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_strings.dart';
import 'imposta_password_screen.dart';

class DatiBambinoScreen extends StatefulWidget {
  const DatiBambinoScreen({super.key});

  @override
  State<DatiBambinoScreen> createState() => _DatiBambinoScreenState();
}

class _DatiBambinoScreenState extends State<DatiBambinoScreen> {
  final _nomeController = TextEditingController();
  final _cognomeController = TextEditingController();
  final _espertoController = TextEditingController();
  int? _etaSelected;
  String? _diagnosiSelected;

  static const List<String> _diagnosiOptions = [
    'Autismo (ASD)',
    'ADHD',
    'Sindrome di Down',
    'Disprassia',
    'Disturbo del linguaggio',
    'Ritardo cognitivo',
    'Altro',
  ];

  @override
  void dispose() {
    _nomeController.dispose();
    _cognomeController.dispose();
    _espertoController.dispose();
    super.dispose();
  }

  Widget _buildField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    String? hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'SFProText',
            fontWeight: FontWeight.w500,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 322,
          height: 45,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: hintText != null
                  ? const TextStyle(color: AppColors.inputHint)
                  : null,
              filled: true,
              fillColor: AppColors.signupInputFill,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEtaDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.bambinoEta,
          style: TextStyle(
            fontFamily: 'SFProText',
            fontWeight: FontWeight.w500,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        DropdownMenu<int>(
          width: 322,
          menuHeight: 200,
          initialSelection: _etaSelected,
          textStyle: const TextStyle(
            fontFamily: 'SFProText',
            fontSize: 16,
            color: Colors.black,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: AppColors.signupInputFill,
            isDense: true,
            constraints: const BoxConstraints.tightFor(height: 45),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 13,
            ),
          ),
          dropdownMenuEntries: List.generate(
            18,
            (i) => DropdownMenuEntry<int>(value: i + 1, label: '${i + 1}'),
          ),
          onSelected: (val) => setState(() => _etaSelected = val),
        ),
      ],
    );
  }

  Widget _buildDiagnosiDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.bambinodiagnosi,
          style: TextStyle(
            fontFamily: 'SFProText',
            fontWeight: FontWeight.w500,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        DropdownMenu<String>(
          width: 322,
          menuHeight: 200,
          initialSelection: _diagnosiSelected,
          textStyle: const TextStyle(
            fontFamily: 'SFProText',
            fontSize: 16,
            color: Colors.black,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: AppColors.signupInputFill,
            isDense: true,
            constraints: const BoxConstraints.tightFor(height: 45),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 13,
            ),
          ),
          dropdownMenuEntries: _diagnosiOptions
              .map((d) => DropdownMenuEntry<String>(value: d, label: d))
              .toList(),
          onSelected: (val) => setState(() => _diagnosiSelected = val),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Image.asset(
                        'assets/images/Vector.png',
                        width: 28,
                        height: 28,
                      ),
                    ),
                  ),
                  const Text(
                    'Dati Bambino',
                    style: TextStyle(
                      fontFamily: 'SFProText',
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildField(AppStrings.bambinoNome, _nomeController),
                      const SizedBox(height: 16),
                      _buildField(
                        AppStrings.bambinoCognome,
                        _cognomeController,
                      ),
                      const SizedBox(height: 16),
                      _buildEtaDropdown(),
                      const SizedBox(height: 16),
                      _buildField(
                        AppStrings.bambinoEsperto,
                        _espertoController,
                      ),
                      const SizedBox(height: 16),
                      _buildDiagnosiDropdown(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: AppStrings.signupTcText,
                        style: TextStyle(
                          fontFamily: 'SFProText',
                          fontWeight: FontWeight.w300,
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                      TextSpan(
                        text: AppStrings.signupTcLink,
                        style: TextStyle(
                          fontFamily: 'SFProText',
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 60),
              Center(
                child: AuthButton(
                  type: AuthButtonType.continua,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ImpostaPasswordScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
