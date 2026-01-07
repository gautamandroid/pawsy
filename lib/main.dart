import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/theme/pawsy_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await EasyLocalization.ensureInitialized();

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']!;
  Stripe.instance.applySettings();

  runApp(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('is')],
        startLocale: const Locale('en'),
        fallbackLocale: const Locale('is'),
        useOnlyLangCode: true,
        path: TextConstants.translationsPath,
        child: const Pawsy(),
      ),
    ),
  );
}

class Pawsy extends ConsumerStatefulWidget {
  const Pawsy({super.key});

  @override
  ConsumerState<Pawsy> createState() => _PawsyState();
}

class _PawsyState extends ConsumerState<Pawsy> {
  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Pawsy',
      debugShowCheckedModeBanner: false,
      theme: pawsyLightTheme,
      routerConfig: router,
      builder: DevicePreview.appBuilder,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
