import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technical_test/src/core/botton.dart';
import 'package:technical_test/src/core/dialog_popup.dart';
import 'package:technical_test/src/core/hendler_location.dart';
import 'package:technical_test/src/core/loading/custom_loading.dart';
import 'package:technical_test/src/core/location_provider.dart';
import 'package:technical_test/src/core/media_colors.dart';
import 'package:technical_test/src/features/dashboard/data/models/dashboard_model.dart';
import 'package:technical_test/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:technical_test/src/features/dashboard/presentation/bloc/dashboard_event.dart';
import 'package:technical_test/src/features/dashboard/presentation/bloc/dashboard_state.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late DashboardBloc _dashboardBloc;
  bool isLoading = false;
  DashboardModel? dashboardModel;
  @override
  void initState() {
    super.initState();
    _dashboardBloc = context.read<DashboardBloc>();

    _dashboardBloc.add(GetDashRequested());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onRequestPermission(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Dashboard",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocListener<DashboardBloc, DashboardState>(
        listener: (context, state) {
          if (state is GetDashLoading) {
            LoadingDialog.show(context);
          } else if (state is GetDashLoaded) {
            isLoading = true;
            dashboardModel = state.data;
            LoadingDialog.hide(context);
          } else if (state is GetDashFailure) {
            LoadingDialog.hide(context);
          }
        },
        child: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            return isLoading ? bodyData(size) : const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Padding bodyData(Size size) {
    return Padding(
      padding: const EdgeInsets.only(right: 25, left: 25),
      child: Column(
        children: [
          Center(
            child: Text(
              "${dashboardModel?.gritting ?? ''}, Absensi Hari ini",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: size.height * 0.1),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              border: Border.all(width: 1, color: AppColors.primary),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              children: [
                Text("Checkin anda : ${dashboardModel?.checkin ?? '-'}"),
                Text("Checkout anda : ${dashboardModel?.checkout ?? '-'}"),
              ],
            ),
          ),
          SizedBox(height: size.height * 0.06),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomButton(
                  expanded: true,
                  type: UIButtonType.filled,
                  size: UIButtonSize.medium,
                  child: Text("Check In"),
                  onPressed: () {
                    checkin();
                  },
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: CustomButton(
                  expanded: true,
                  type: UIButtonType.filled,
                  size: UIButtonSize.medium,
                  child: Text("Check Out"),
                  onPressed: () {
                    checkout();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void checkin() {
    //
  }

  void checkout() {
    //
  }

  Future<void> onRequestPermission(BuildContext context) async {
    final locationServiceEnabled = await isLocationServiceEnabled();
    if (!locationServiceEnabled) {
      if (!context.mounted) return;
      hendlerPopup(context);
    }

    final checking = await checkAndRequestPermission();
    if (!checking) {
      if (!context.mounted) return;
      hendlerPopup(context);
    }
    setState(() {});
  }

  void hendlerPopup(BuildContext context) async {
    await UIDialog.confirm(
      context: context,
      title: 'Layanan Lokasi Nonaktif',
      subtitle: 'Silakan aktifkan layanan lokasi di pengaturan perangkat.',
      confirmText: 'Buka Pengaturan',
      cancelText: 'Batal',
      onConfirm: () {
        Navigator.of(context).pop();
        openAppSetting();
      },
      onCancel: () {
        Navigator.of(context).pop();
      },
    );
  }
}
