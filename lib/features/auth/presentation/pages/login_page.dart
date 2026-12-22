import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/core.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  Future<void> _launchPrivacyPolicy(BuildContext context) async {
    final isOnline = await NetworkHelper.checkConnection(context);
    if (!isOnline) return;

    final Uri url = Uri.parse('https://www.flutterfirecamp.dev/legal');
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        if (context.mounted) {
          AppSnackBar.showError(
            context,
            "Impossible d'ouvrir le lien : https://www.flutterfirecamp.dev/legal",
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        AppSnackBar.showError(context, "Erreur lors de l'ouverture : $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthErrorState) {
            AppSnackBar.showError(context, state.message);
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final isLoading = state is AuthLoadingState;

            return SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 3.h,
                          ),
                          child: Column(
                            mainAxisAlignment: .center,
                            crossAxisAlignment: .center,
                            children: [
                              const Spacer(),
                              SizedBox(
                                height: 22.h,
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  fit: .contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Center(
                                      child: Text(
                                        "FFSC",
                                        style: AppTextStyles.h1.copyWith(
                                          color: AppColors.skyBlue,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              SizedBox(height: 2.5.h),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Flutter",
                                      style: AppTextStyles.heroTitle.copyWith(
                                        color: AppColors.flutterLightBlue,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "Fire\n",
                                      style: AppTextStyles.heroTitle.copyWith(
                                        color: AppColors.firebaseOrange,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "Summer ",
                                      style: AppTextStyles.heroSubtitle
                                          .copyWith(
                                            fontWeight: .bold,
                                            color: AppColors.firebaseYellow,
                                          ),
                                    ),
                                    TextSpan(
                                      text: "Camp 💙☀️",
                                      style: AppTextStyles.heroSubtitle
                                          .copyWith(
                                            color: AppColors.textPrimary,
                                          ),
                                    ),
                                  ],
                                ),
                                textAlign: .center,
                              ),
                              SizedBox(height: 1.2.h),
                              Text(
                                "Portail Apprenant",
                                textAlign: .center,
                                style: AppTextStyles.bodyMedium,
                              ),
                              SizedBox(height: 3.h),

                              // Authentication Box
                              Container(
                                padding: EdgeInsets.all(6.w),
                                decoration: BoxDecoration(
                                  color: AppColors.card,
                                  borderRadius: AppRadius.circular20,
                                  border: Border.all(
                                    color: AppColors.borderSubtle,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: .stretch,
                                  children: [
                                    Text("Connexion", style: AppTextStyles.h3),
                                    SizedBox(height: 1.2.h),
                                    Text(
                                      "Connectez-vous avec le compte Google associé à votre candidature du programme.",
                                      style: AppTextStyles.bodySmall,
                                    ),
                                    SizedBox(height: 3.h),
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        onPressed: isLoading
                                            ? null
                                            : () async {
                                                final isOnline =
                                                    await NetworkHelper.checkConnection(
                                                      context,
                                                    );
                                                if (!isOnline) return;
                                                if (context.mounted) {
                                                  context.read<AuthBloc>().add(
                                                    SignInWithGoogleRequested(),
                                                  );
                                                }
                                              },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.skyBlue,
                                          foregroundColor: const Color(
                                            0xFF070A13,
                                          ),
                                          disabledBackgroundColor: AppColors
                                              .skyBlue
                                              .withValues(alpha: 0.65),
                                          disabledForegroundColor: const Color(
                                            0xFF070A13,
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 1.8.h,
                                          ),
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: AppRadius.circular14,
                                          ),
                                          elevation: 2,
                                        ),
                                        child: isLoading
                                            ? Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const SizedBox(
                                                    width: 22,
                                                    height: 22,
                                                    child:
                                                        CircularProgressIndicator(
                                                          strokeWidth: 2.5,
                                                          color: Color(
                                                            0xFF070A13,
                                                          ),
                                                        ),
                                                  ),
                                                  SizedBox(width: 3.w),
                                                  Text(
                                                    "Connexion en cours...",
                                                    style: AppTextStyles.button
                                                        .copyWith(
                                                          color: const Color(
                                                            0xFF070A13,
                                                          ),
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ],
                                              )
                                            : Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  AppIcons.google(
                                                    color: const Color(
                                                      0xFF070A13,
                                                    ),
                                                    size: 20,
                                                  ),
                                                  SizedBox(width: 3.w),
                                                  Text(
                                                    "Continuer avec Google",
                                                    style: AppTextStyles.button
                                                        .copyWith(
                                                          color: const Color(
                                                            0xFF070A13,
                                                          ),
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Center(
                                      child: InkWell(
                                        onTap: () =>
                                            _launchPrivacyPolicy(context),
                                        borderRadius: AppRadius.circular8,
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 2.w,
                                            vertical: 0.8.h,
                                          ),
                                          child: Text(
                                            "Politique de Confidentialité",
                                            style: AppTextStyles.bodySmall
                                                .copyWith(
                                                  color: AppColors.skyBlue,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      AppColors.skyBlue,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
