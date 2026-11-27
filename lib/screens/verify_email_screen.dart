import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/services/auth_service.dart';

class VerifyEmailScreen extends StatefulWidget {
  final User user;
  final VoidCallback onVerified;

  const VerifyEmailScreen({
    super.key,
    required this.user,
    required this.onVerified,
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  bool _isChecking = false;
  bool _isResending = false;
  int _resendCooldown = 0;
  Timer? _cooldownTimer;

  // Localized dictionary for all 13 supported languages
  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'title': 'Verify Your Email',
      'desc': 'We sent a verification link to {email}. Please check your inbox (and spam folder) and click the link to verify.',
      'btnCheck': 'I Verified My Email',
      'btnResend': 'Resend Verification Email',
      'btnResendSec': 'Resend ({seconds}s)',
      'btnLogout': 'Log Out / Sign In with Different Account',
      'msgSuccess': 'Email verified successfully!',
      'msgNotVerified': 'Email not verified yet. Please click the link in your inbox.',
      'msgResent': 'Verification e-mail resent. Please check your inbox.',
      'msgError': 'Error: ',
      'spamTip': 'If you do not see the email in your inbox, please check your **Spam or Junk** folder.',
    },
    'tr': {
      'title': 'E-postanızı Doğrulayın',
      'desc': '{email} adresine bir doğrulama bağlantısı gönderdik. Lütfen gelen kutunuzu (ve spam kutusunu) kontrol ederek bağlantıya tıklayın.',
      'btnCheck': 'E-postamı Doğruladım',
      'btnResend': 'Doğrulama E-postası Tekrar Gönder',
      'btnResendSec': 'Tekrar Gönder ({seconds}s)',
      'btnLogout': 'Farklı Hesapla Giriş Yap / Çıkış Yap',
      'msgSuccess': 'E-posta başarıyla doğrulandı!',
      'msgNotVerified': 'E-posta henüz doğrulanmamış. Lütfen gelen kutunuzdaki bağlantıya tıklayın.',
      'msgResent': 'Doğrulama e-postası tekrar gönderildi. Lütfen gelen kutunuzu kontrol edin.',
      'msgError': 'Hata oluştu: ',
      'spamTip': 'E-postayı gelen kutunuzda göremiyorsanız, lütfen **Gereksiz (Spam)** klasörünü kontrol edin.',
    },
    'es': {
      'title': 'Verifica tu correo',
      'desc': 'Enviamos un enlace de verificación a {email}. Por favor, revisa tu bandeja de entrada (y carpeta de spam) y haz clic en el enlace.',
      'btnCheck': 'Ya verifiqué mi correo',
      'btnResend': 'Reenviar correo de verificación',
      'btnResendSec': 'Reenviar ({seconds}s)',
      'btnLogout': 'Cerrar sesión / Iniciar con otra cuenta',
      'msgSuccess': '¡Correo verificado con éxito!',
      'msgNotVerified': 'Correo aún no verificado. Por favor, haz clic en el enlace de tu bandeja de entrada.',
      'msgResent': 'Correo de verificación reenviado. Revisa tu bandeja de entrada.',
      'msgError': 'Error: ',
      'spamTip': 'Si no ves el correo en tu bandeja de entrada, por favor revisa la carpeta de **Correo no deseado/Spam**.',
    },
    'fr': {
      'title': 'Vérifiez votre e-mail',
      'desc': 'Nous avons envoyé un lien de vérification à {email}. Veuillez vérifier votre boîte de réception (et vos spams) et cliquer sur le lien.',
      'btnCheck': 'J\'ai vérifié mon e-mail',
      'btnResend': 'Renvoyer l\'e-mail de vérification',
      'btnResendSec': 'Renvoyer ({seconds}s)',
      'btnLogout': 'Se déconnecter / Se connecter avec un autre compte',
      'msgSuccess': 'E-mail vérifié avec succès !',
      'msgNotVerified': 'E-mail non encore vérifié. Veuillez cliquer sur le lien dans votre boîte de réception.',
      'msgResent': 'E-mail de vérification renvoyé. Veuillez vérifier votre boîte de réception.',
      'msgError': 'Erreur : ',
      'spamTip': 'Si vous ne voyez pas l\'e-mail dans votre boîte de réception, veuillez vérifier votre dossier **Indésirables/Spam**.',
    },
    'de': {
      'title': 'E-Mail bestätigen',
      'desc': 'Wir haben einen Bestätigungslink an {email} gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.',
      'btnCheck': 'Ich habe meine E-Mail bestätigt',
      'btnResend': 'Bestätigungs-E-Mail erneut senden',
      'btnResendSec': 'Erneut senden ({seconds}s)',
      'btnLogout': 'Abmelden / Mit anderem Konto anmelden',
      'msgSuccess': 'E-Mail erfolgreich bestätigt!',
      'msgNotVerified': 'E-Mail noch nicht bestätigt. Bitte klicken Sie auf den Link in Ihrem Posteingang.',
      'msgResent': 'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.',
      'msgError': 'Fehler: ',
      'spamTip': 'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.',
    },
    'it': {
      'title': 'Verifica la tua email',
      'desc': 'Abbiamo inviato un link di verifica a {email}. Controlla la tua casella di posta (e la cartella spam) e clicca sul link.',
      'btnCheck': 'Ho verificato la mia email',
      'btnResend': 'Invia di nuovo email di verifica',
      'btnResendSec': 'Invia di nuovo ({seconds}s)',
      'btnLogout': 'Disconnetti / Accedi con un altro account',
      'msgSuccess': 'Email verificata con successo!',
      'msgNotVerified': 'Email non ancora verificata. Clicca sul link nella tua casella di posta.',
      'msgResent': 'Email di verifica inviata di nuovo. Controlla la tua casella di posta.',
      'msgError': 'Errore: ',
      'spamTip': 'Se non vedi l\'email nella tua casella di posta, controlla la cartella **Spam/Posta indesiderata**.',
    },
    'pt': {
      'title': 'Verifique seu e-mail',
      'desc': 'Enviamos um link de verificação para {email}. Verifique sua caixa de entrada (e pasta de spam) e clique no link.',
      'btnCheck': 'Verifiquei meu e-mail',
      'btnResend': 'Reenviar e-mail de verificação',
      'btnResendSec': 'Reenviar ({seconds}s)',
      'btnLogout': 'Sair / Entrar com outra conta',
      'msgSuccess': 'E-mail verificado com sucesso!',
      'msgNotVerified': 'E-mail ainda não verificado. Clique no link em sua caixa de entrada.',
      'msgResent': 'E-mail de verificação reenviado. Verifique sua caixa de entrada.',
      'msgError': 'Erro: ',
      'spamTip': 'Se você não vir o e-mail em sua caixa de entrada, verifique sua pasta de **Spam/Lixo Eletrônico**.',
    },
    'ru': {
      'title': 'Подтвердите ваш email',
      'desc': 'Мы отправили ссылку для подтверждения на {email}. Пожалуйста, проверьте папку "Входящие" (и спам) и нажмите на ссылку.',
      'btnCheck': 'Я подтвердил свой email',
      'btnResend': 'Отправить письмо еще раз',
      'btnResendSec': 'Повторить ({seconds}с)',
      'btnLogout': 'Выйти / Войти под другой учетной записью',
      'msgSuccess': 'Email успешно подтвержден!',
      'msgNotVerified': 'Email еще не подтвержден. Пожалуйста, нажмите на ссылку в письме.',
      'msgResent': 'Письмо отправлено повторно. Проверьте почту.',
      'msgError': 'Ошибка: ',
      'spamTip': 'Если вы не видите письмо во входящих, пожалуйста, проверьте папку **Спам/Нежелательная почта**.',
    },
    'ar': {
      'title': 'تأكيد بريدك الإلكتروني',
      'desc': 'لقد أرسلنا رابط التأكيد إلى {email}. يرجى التحقق من صندوق الوارد (ومجلد الرسائل غير المرغوب فيها) والضغط على الرابط.',
      'btnCheck': 'لقد أكدت بريدي الإلكتروني',
      'btnResend': 'إعادة إرسال بريد التأكيد',
      'btnResendSec': 'إعادة إرسال ({seconds} ثانية)',
      'btnLogout': 'تسجيل الخروج / الدخول بحساب آخر',
      'msgSuccess': 'تم تأكيد البريد الإلكتروني بنجاح!',
      'msgNotVerified': 'البريد الإلكتروني لم يتم تأكيده بعد. يرجى الضغط على الرابط في صندوق الوارد الخاص بك.',
      'msgResent': 'تم إعادة إرسال بريد التأكيد. يرجى التحقق من صندوق الوارد.',
      'msgError': 'حدث خطأ: ',
      'spamTip': 'إذا لم تجد البريد الإلكتروني في صندوق الوارد، يرجى التحقق من مجلد **الرسائل غير المرغوب فيها (Spam)**.',
    },
    'hi': {
      'title': 'अपना ईमेल सत्यापित करें',
      'desc': 'हमने {email} पर एक सत्यापन लिंक भेजा है। कृपया अपना इनबॉक्स (और स्पैम फ़ोल्डर) देखें और लिंक पर क्लिक करें।',
      'btnCheck': 'मैंने अपना ईमेल सत्यापित कर लिया है',
      'btnResend': 'सत्यापन ईमेल फिर से भेजें',
      'btnResendSec': 'फिर से भेजें ({seconds}s)',
      'btnLogout': 'लॉग आउट / किसी अन्य खाते से लॉग इन करें',
      'msgSuccess': 'ईमेल सफलतापूर्वक सत्यापित किया गया!',
      'msgNotVerified': 'ईमेल अभी सत्यापित नहीं हुआ है। कृपया अपने इनबॉक्स में लिंक पर क्लिक करें।',
      'msgResent': 'सत्यापन ईमेल फिर से भेजा गया। कृपया अपना इनबॉक्स देखें।',
      'msgError': 'त्रुटि: ',
      'spamTip': 'यदि आपको ईमेल इनबॉक्स में नहीं दिख रहा है, तो कृपया अपने **स्पैम/जंक** फ़ोल्डर की जांच करें।',
    },
    'zh': {
      'title': '验证您的邮箱',
      'desc': '我们已向 {email} 发送了验证链接。请检查您的收件箱（和垃圾邮件文件夹）并点击链接。',
      'btnCheck': '我已验证邮箱',
      'btnResend': '重新发送验证邮件',
      'btnResendSec': '重新发送 ({seconds}秒)',
      'btnLogout': '退出登录 / 使用其他账号登录',
      'msgSuccess': '邮箱验证成功！',
      'msgNotVerified': '邮箱尚未验证。请点击收件箱中的链接。',
      'msgResent': '验证邮件已重新发送。请检查收件箱。',
      'msgError': '错误：',
      'spamTip': '如果您在收件箱中没有看到邮件，请检查您的**垃圾邮件/广告邮件**文件夹。',
    },
    'ja': {
      'title': 'メールアドレスを検証',
      'desc': '{email} に検証リンクを送信しました。受信トレイ（および迷惑メールフォルダ）を確認し、リンクをクリックしてください。',
      'btnCheck': 'メールアドレスを検証しました',
      'btnResend': '検証メールを再送信',
      'btnResendSec': '再送信 ({seconds}秒)',
      'btnLogout': 'ログアウト / 別のカウントでログイン',
      'msgSuccess': 'メールアドレスが正常に検証されました！',
      'msgNotVerified': 'メールアドレスはまだ検証されていません。受信トレイのリンクをクリックしてください。',
      'msgResent': '検証メールを再送信しました。受信トレイを確認してください。',
      'msgError': 'エラー：',
      'spamTip': 'メールが届いていない場合は、**迷惑メールフォルダ**をご確認ください。',
    },
    'ko': {
      'title': '이메일 주소 인증',
      'desc': '{email} 주소로 인증 링크를 전송했습니다. 받은 편지함(및 스팸 보관함)을 확인하여 링크를 클릭해 주세요.',
      'btnCheck': '이메일 주소를 인증했습니다',
      'btnResend': '인증 이메일 재전송',
      'btnResendSec': '재전송 ({seconds}초)',
      'btnLogout': '로그아웃 / 다른 계정으로 로그인',
      'msgSuccess': '이메일이 성공적으로 인증되었습니다!',
      'msgNotVerified': '이메일이 아직 인증되지 않았습니다. 받은 편지함의 링크를 클릭해 주세요.',
      'msgResent': '인증 이메일이 재전송되었습니다. 받은 편지함을 확인해 주세요.',
      'msgError': '오류: ',
      'spamTip': '이메일이 받은 편지함에 보이지 않으면 **스팸 보관함**을 확인해 주세요.',
    }
  };

  // Helper method to retrieve localized string dynamically
  String _t(String key, {String? param1, String? param2}) {
    final lang = Localizations.localeOf(context).languageCode;
    final dict = _translations[lang] ?? _translations['en']!;
    String value = dict[key] ?? _translations['en']![key] ?? key;
    
    if (param1 != null) {
      value = value.replaceAll('{email}', param1);
    }
    if (param2 != null) {
      value = value.replaceAll('{seconds}', param2);
    }
    return value;
  }

  @override
  void initState() {
    super.initState();
    // Start resend cooldown of 15 seconds initially just to be safe
    _startCooldown(15);
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    super.dispose();
  }

  void _startCooldown(int seconds) {
    setState(() {
      _resendCooldown = seconds;
    });
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCooldown <= 1) {
        timer.cancel();
        if (mounted) {
          setState(() {
            _resendCooldown = 0;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _resendCooldown--;
          });
        }
      }
    });
  }

  Future<void> _checkEmailVerified() async {
    if (_isChecking) return;
    setState(() => _isChecking = true);

    try {
      // Reload user data to get fresh emailVerified status
      await widget.user.reload();
      final freshUser = FirebaseAuth.instance.currentUser;
      
      if (freshUser != null && freshUser.emailVerified) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_t('msgSuccess')),
              backgroundColor: Colors.green,
            ),
          );
          widget.onVerified();
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_t('msgNotVerified')),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${_t('msgError')}${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isChecking = false);
      }
    }
  }

  Future<void> _resendVerificationEmail() async {
    if (_isResending || _resendCooldown > 0) return;
    setState(() => _isResending = true);

    try {
      await widget.user.sendEmailVerification();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_t('msgResent')),
            backgroundColor: Colors.green,
          ),
        );
      }
      _startCooldown(60); // 60 seconds cooldown for next resend
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${_t('msgError')}${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isResending = false);
      }
    }
  }

  Future<void> _logout() async {
    try {
      await AuthService.instance.signOut();
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      debugPrint("Çıkış hatası: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF14142B), const Color(0xFF080811)]
                : [Colors.grey.shade50, Colors.grey.shade200],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                // Glassy Icon Container
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.03),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.black.withValues(alpha: 0.05),
                    ),
                  ),
                  child: Icon(
                    Icons.mark_email_unread_rounded,
                    size: 72,
                    color: isDark ? const Color(0xFF3F8CFF) : const Color(0xFF2196F3),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  _t('title'),
                  style: GoogleFonts.outfit(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    _t('desc', param1: widget.user.email ?? ""),
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      color: isDark ? Colors.white60 : Colors.black54,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                // Spam Callout Box
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.orange.withValues(alpha: 0.08)
                        : Colors.orange.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.orange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: Colors.orangeAccent,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _t('spamTip'),
                          style: GoogleFonts.outfit(
                            fontSize: 13.5,
                            color: isDark ? Colors.white70 : Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Verified check button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isChecking ? null : _checkEmailVerified,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? const Color(0xFF3F8CFF) : const Color(0xFF2196F3),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      shadowColor: (isDark ? const Color(0xFF3F8CFF) : const Color(0xFF2196F3)).withValues(alpha: 0.3),
                    ),
                    child: _isChecking
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            _t('btnCheck'),
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                // Resend button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: (_isResending || _resendCooldown > 0) ? null : _resendVerificationEmail,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.15)
                            : Colors.black.withValues(alpha: 0.15),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: _isResending
                        ? const CircularProgressIndicator()
                        : Text(
                            _resendCooldown > 0
                                ? _t('btnResendSec', param2: _resendCooldown.toString())
                                : _t('btnResend'),
                            style: GoogleFonts.outfit(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: isDark ? Colors.white.withValues(alpha: 0.87) : Colors.black87,
                            ),
                          ),
                  ),
                ),
                const Spacer(),
                // Sign out link
                TextButton.icon(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout_rounded, size: 18, color: Colors.redAccent),
                  label: Text(
                    _t('btnLogout'),
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
