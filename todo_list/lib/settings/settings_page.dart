import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/settings/settings_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsCubit(),
      child: BlocBuilder<SettingsCubit, bool>(
        builder: (context, isDarkTheme) {
          // Определяем цвета в зависимости от текущего состояния (false или true)
          final backgroundColor = isDarkTheme
              ? const Color(0xFF121212)
              : Colors.white;
          final textColor = isDarkTheme ? Colors.white : Colors.black;

          return Scaffold(
            backgroundColor: backgroundColor,
            appBar: AppBar(
              backgroundColor: backgroundColor,
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: true,
              iconTheme: IconThemeData(color: textColor),
              title: Text(
                'Настройки',
                style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
              ),
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isDarkTheme ? Colors.white24 : Color(0xFFDCDCDC),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Тёмная тема',
                      style: TextStyle(color: textColor, fontSize: 16),
                    ),
                    Switch(
                      value: isDarkTheme,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        context.read<SettingsCubit>().changeTheme();
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
