import 'package:flutter/material.dart';
import 'package:my_travaly_task/core/bases/base_stateful_widget_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseStatefulWidgetState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("HomeScreen", style: theme.textTheme.titleLarge),
      ),
    );
  }
}
