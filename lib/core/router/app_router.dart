import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../accessibility/accessible_route.dart';
import '../../features/antrean/presentation/screens/detail_antrean_screen.dart';
import '../../features/booking/presentation/screens/booking_step1_poli_screen.dart';
import '../../features/booking/presentation/screens/booking_step2_dokter_screen.dart';
import '../../features/booking/presentation/screens/booking_step3_jadwal_screen.dart';
import '../../features/booking/presentation/screens/booking_step4_pasien_screen.dart';
import '../../features/booking/presentation/screens/booking_step6_success_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/news/presentation/screens/news_detail_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/riwayat/presentation/screens/detail_riwayat_screen.dart';
import '../../features/services/presentation/screens/pelayanan_operasi_screen.dart';
import '../../features/services/presentation/screens/rawat_inap_screen.dart';
import '../../features/settings/presentation/screens/faq_screen.dart';
import '../../features/settings/presentation/screens/kritik_saran_screen.dart';
import '../../features/settings/presentation/screens/ubah_kata_sandi_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/booking/step-1',
        name: 'booking-step-1',
        builder: (context, state) => const AccessibleRoute(
          title: 'Pilih Poliklinik',
          child: BookingStep1PoliScreen(),
        ),
      ),
      GoRoute(
        path: '/booking/step-2',
        name: 'booking-step-2',
        builder: (context, state) => const AccessibleRoute(
          title: 'Pilih Dokter',
          child: BookingStep2DokterScreen(),
        ),
      ),
      GoRoute(
        path: '/booking/step-3',
        name: 'booking-step-3',
        builder: (context, state) => const AccessibleRoute(
          title: 'Pilih Jadwal Konsultasi',
          child: BookingStep3JadwalScreen(),
        ),
      ),
      GoRoute(
        path: '/booking/step-4',
        name: 'booking-step-4',
        builder: (context, state) => const AccessibleRoute(
          title: 'Konfirmasi Data Pasien',
          child: BookingStep4PasienScreen(),
        ),
      ),
      GoRoute(
        path: '/booking/success',
        name: 'booking-success',
        builder: (context, state) => const AccessibleRoute(
          title: 'Antrian Berhasil Didaftarkan',
          child: BookingStep6SuccessScreen(),
        ),
      ),
      GoRoute(
        path: '/detail-antrean',
        name: 'detail-antrean',
        builder: (context, state) => const AccessibleRoute(
          title: 'Detail Antrean',
          child: DetailAntreanScreen(),
        ),
      ),
      GoRoute(
        path: '/detail-antrean/:id',
        name: 'detail-antrean-by-id',
        builder: (context, state) => AccessibleRoute(
          title: 'Detail Antrean',
          child: DetailAntreanScreen(
            appointmentId: state.pathParameters['id'],
          ),
        ),
      ),
      GoRoute(
        path: '/rawat-inap',
        name: 'rawat-inap',
        builder: (context, state) => const AccessibleRoute(
          title: 'Ketersediaan Kamar Rawat Inap',
          child: RawatInapScreen(),
        ),
      ),
      GoRoute(
        path: '/pelayanan-operasi',
        name: 'pelayanan-operasi',
        builder: (context, state) => const AccessibleRoute(
          title: 'Info Pelayanan Operasi',
          child: PelayananOperasiScreen(),
        ),
      ),
      GoRoute(
        path: '/ubah-kata-sandi',
        name: 'ubah-kata-sandi',
        builder: (context, state) => const AccessibleRoute(
          title: 'Ubah Kata Sandi',
          child: UbahKataSandiScreen(),
        ),
      ),
      GoRoute(
        path: '/kritik-saran',
        name: 'kritik-saran',
        builder: (context, state) => const AccessibleRoute(
          title: 'Kritik dan Saran Layanan',
          child: KritikSaranScreen(),
        ),
      ),
      GoRoute(
        path: '/faq',
        name: 'faq',
        builder: (context, state) => const AccessibleRoute(
          title: 'Bantuan dan FAQ',
          child: FaqScreen(),
        ),
      ),
      GoRoute(
        path: '/berita/:id',
        name: 'news-detail',
        builder: (context, state) => AccessibleRoute(
          title: 'Detail Berita',
          child: NewsDetailScreen(
            articleId: state.pathParameters['id'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/notifikasi',
        name: 'notifikasi',
        builder: (context, state) => const AccessibleRoute(
          title: 'Notifikasi',
          child: NotificationsScreen(),
        ),
      ),
      GoRoute(
        path: '/riwayat/:id',
        name: 'detail-riwayat',
        builder: (context, state) => AccessibleRoute(
          title: 'Detail Pemeriksaan',
          child: DetailRiwayatScreen(
            visitId: state.pathParameters['id'] ?? '',
          ),
        ),
      ),
    ],
  );
});
