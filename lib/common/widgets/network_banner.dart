import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/network_cubit.dart';
import '../../core/theme/app_colors.dart';

class NetworkBanner extends StatelessWidget {
  final Widget child;

  const NetworkBanner({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NetworkCubit, NetworkStatus>(
      builder: (context, status) {
        return Column(
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              child: status == NetworkStatus.disconnected
                  ? Container(
                      width: double.infinity,
                      color: AppColors.error,
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 12,
                      ),
                      child: SafeArea(
                        bottom: false,
                        child: const Text(
                          'Mất kết nối mạng, vui lòng kiểm tra lại',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            Expanded(child: child),
          ],
        );
      },
    );
  }
}
