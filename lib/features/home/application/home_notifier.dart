import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';

class UpcomingAppointment {
  const UpcomingAppointment({
    required this.id,
    required this.doctorName,
    required this.clinicInfo,
    required this.badgeLabel,
    required this.dateLabel,
    required this.timeLabel,
    required this.userQueueNumber,
    required this.currentQueueNumber,
  });

  final String id;
  final String doctorName;
  final String clinicInfo;
  final String badgeLabel;
  final String dateLabel;
  final String timeLabel;
  final int userQueueNumber;
  final int currentQueueNumber;

  UpcomingAppointment copyWith({
    int? currentQueueNumber,
  }) {
    return UpcomingAppointment(
      id: id,
      doctorName: doctorName,
      clinicInfo: clinicInfo,
      badgeLabel: badgeLabel,
      dateLabel: dateLabel,
      timeLabel: timeLabel,
      userQueueNumber: userQueueNumber,
      currentQueueNumber: currentQueueNumber ?? this.currentQueueNumber,
    );
  }
}

class HospitalServiceItem {
  const HospitalServiceItem({
    required this.id,
    required this.title,
    required this.semanticDescription,
    required this.iconAsset,
    required this.iconBgColor,
  });

  final String id;
  final String title;
  final String semanticDescription;
  final String iconAsset;
  final Color iconBgColor;
}

class HomeState {
  const HomeState({
    required this.dateText,
    required this.userName,
    required this.searchQuery,
    required this.selectedNavIndex,
    required this.upcomingAppointments,
    required this.services,
  });

  final String dateText;
  final String userName;
  final String searchQuery;
  final int selectedNavIndex;
  final List<UpcomingAppointment> upcomingAppointments;
  final List<HospitalServiceItem> services;

  UpcomingAppointment? findAppointmentById(String? id) {
    if (upcomingAppointments.isEmpty) return null;
    if (id == null || id.isEmpty) return upcomingAppointments.first;
    return upcomingAppointments.firstWhere(
      (a) => a.id == id,
      orElse: () => upcomingAppointments.first,
    );
  }

  HomeState copyWith({
    String? searchQuery,
    int? selectedNavIndex,
    List<UpcomingAppointment>? upcomingAppointments,
  }) {
    return HomeState(
      dateText: dateText,
      userName: userName,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedNavIndex: selectedNavIndex ?? this.selectedNavIndex,
      upcomingAppointments: upcomingAppointments ?? this.upcomingAppointments,
      services: services,
    );
  }
}

class HomeNotifier extends Notifier<HomeState> {
  @override
  HomeState build() {
    return const HomeState(
      dateText: '30 September 2026',
      userName: 'Ahmed',
      searchQuery: '',
      selectedNavIndex: 0,
      upcomingAppointments: [
        UpcomingAppointment(
          id: 'appt-initial',
          doctorName: 'Dr. Malik Kudus',
          clinicInfo: 'Klinik Spesialis • Poli Anak',
          badgeLabel: 'HARI INI',
          dateLabel: 'Senin, 1 November',
          timeLabel: '09.00 - 10.00',
          userQueueNumber: 16,
          currentQueueNumber: 11,
        ),
      ],
      services: [
        HospitalServiceItem(
          id: 'klinik-spesialis',
          title: 'Klinik Spesialis',
          semanticDescription: 'Buka layanan Klinik Spesialis',
          iconAsset: AppAssets.klinikSpesialis,
          iconBgColor: AppColors.iconBgSpesialis,
        ),
        HospitalServiceItem(
          id: 'klinik-eksekutif',
          title: 'Klinik Eksekutif',
          semanticDescription: 'Buka layanan Klinik Eksekutif',
          iconAsset: AppAssets.klinikEksekutif,
          iconBgColor: AppColors.iconBgEksekutif,
        ),
        HospitalServiceItem(
          id: 'telemedicine',
          title: 'Telemedicine',
          semanticDescription: 'Buka layanan konsultasi video Telemedicine',
          iconAsset: AppAssets.telemedicine,
          iconBgColor: AppColors.iconBgTelemedicine,
        ),
        HospitalServiceItem(
          id: 'kanker-terpadu',
          title: 'Kanker Terpadu',
          semanticDescription: 'Buka layanan Kanker Terpadu',
          iconAsset: AppAssets.kankerTerpadu,
          iconBgColor: AppColors.iconBgKanker,
        ),
        HospitalServiceItem(
          id: 'layanan-kamar',
          title: 'Informasi Layanan Kamar',
          semanticDescription: 'Buka Informasi Layanan Kamar Rawat Inap',
          iconAsset: AppAssets.layananKamar,
          iconBgColor: AppColors.iconBgKamar,
        ),
        HospitalServiceItem(
          id: 'layanan-operasi',
          title: 'Informasi Layanan Operasi',
          semanticDescription: 'Buka Informasi Layanan Operasi',
          iconAsset: AppAssets.layananOperasi,
          iconBgColor: AppColors.iconBgOperasi,
        ),
      ],
    );
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setNavIndex(int index) {
    state = state.copyWith(selectedNavIndex: index);
  }

  void addUpcomingAppointment(UpcomingAppointment appointment) {
    state = state.copyWith(
      upcomingAppointments: [appointment, ...state.upcomingAppointments],
      selectedNavIndex: 0,
    );
  }

  void advanceCurrentQueue(String id) {
    state = state.copyWith(
      upcomingAppointments: [
        for (final appt in state.upcomingAppointments)
          if (appt.id == id && appt.currentQueueNumber < appt.userQueueNumber)
            appt.copyWith(currentQueueNumber: appt.currentQueueNumber + 1)
          else
            appt,
      ],
    );
  }

  void cancelAppointment(String id) {
    state = state.copyWith(
      upcomingAppointments:
          state.upcomingAppointments.where((a) => a.id != id).toList(),
    );
  }
}

final homeProvider = NotifierProvider<HomeNotifier, HomeState>(HomeNotifier.new);
