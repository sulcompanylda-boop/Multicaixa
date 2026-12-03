import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Inicializa o serviço de notificações no arranque da app
  static Future<void> init() async {
    // Aponta para o ícone da app gerado no Android via flutter_launcher_icons
    AndroidInitializationSettings initializationSettingsAndroid =
        const AndroidInitializationSettings(
            'icon_notificacao'); // 👈 Corrigido para ponto e vírgula e const

    // Configurações para iOS
    DarwinInitializationSettings initializationSettingsIOS =
        const DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notificationsPlugin.initialize(
      settings: initializationSettings,
    );

    // Solicita permissão no Android 13+ (POST_NOTIFICATIONS)
    final androidImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidImplementation != null) {
      await androidImplementation.requestNotificationsPermission();
    }
  }

  /// Dispara a notificação de transferência/opção realizada
  static Future<void> exibirNotificacao({
    required String titulo,
    required String corpo,
  }) async {
    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'canal_transacoes',
      'Notificações Express',
      channelDescription: 'Alertas de transferências e pagamentos Express',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@drawable/icon_notificacao',
      showWhen: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    // Gerar um ID único baseado no tempo atual
    final int idUnico = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await _notificationsPlugin.show(
      id: idUnico,
      title: titulo,
      body: corpo,
      notificationDetails: notificationDetails,
    );
  }
}
