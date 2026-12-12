import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_demo_book/core/routes.dart';
import 'package:flutter_demo_book/features/ip_info/presentation/ip_info_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/injection.dart';

class IpInfoPage extends StatelessWidget {
  const IpInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<IpInfoBloc>()..add(IpInfoRequested()),
      child: const IpInfoView(),
    );
  }
}

class IpInfoView extends StatelessWidget {
  const IpInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ipinfo'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<IpInfoBloc>().add(IpInfoRequested());
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocBuilder<IpInfoBloc, IpInfoState>(
        builder: (context, state) {
          return switch (state) {
            IpInfoInitial() => const SizedBox.shrink(),
            IpInfoLoading() => const Center(child: CircularProgressIndicator()),
            IpInfoLoaded(:final ipData) => Column(
              children: [
                ListView(
                  padding: EdgeInsets.all(16),
                  children: [
                    ListTile(
                      title: const Text('IP'),
                      subtitle: Text(ipData.ip ?? ''),
                    ),
                    ListTile(
                      title: const Text('City'),
                      subtitle: Text(ipData.city ?? ''),
                    ),
                    ListTile(
                      title: const Text('Region'),
                      subtitle: Text(ipData.region ?? ''),
                    ),
                    ListTile(
                      title: const Text('Country'),
                      subtitle: Text(ipData.country ?? ''),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.pushNamed(AppRoute.second),
                  child: const Text('Go to second screen'),
                ),
              ],
            ),
            IpInfoError(:final message) => Center(
              child: Column(
                children: [
                  Text(message),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () =>
                        context.read<IpInfoBloc>().add(IpInfoRequested()),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}
