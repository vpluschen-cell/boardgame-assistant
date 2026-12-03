import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

void main() {
  runApp(const BoardgameAssistantApp());
}

class BoardgameAssistantApp extends StatelessWidget {
  const BoardgameAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '桌游助手',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF818CF8),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeShellPage(),
    );
  }
}

class HomeShellPage extends StatelessWidget {
  const HomeShellPage({super.key});

  String _platformLabel() {
    if (kIsWeb) {
      return 'Web';
    }
    switch (defaultTargetPlatform.name) {
      case 'android':
        return 'Android';
      case 'iOS':
        return 'iOS';
      case 'ohos':
        return 'HarmonyOS / OHOS';
      case 'macOS':
        return 'macOS';
      case 'linux':
        return 'Linux';
      case 'windows':
        return 'Windows';
      default:
        return defaultTargetPlatform.name;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    const plannedModules = <_ShellModule>[
      _ShellModule(
        icon: Icons.casino_outlined,
        title: '骰子与抽签',
        subtitle: '多面骰、先手抽取、分组工具',
      ),
      _ShellModule(
        icon: Icons.leaderboard_outlined,
        title: '计分板',
        subtitle: '多玩家计分、回合统计与历史记录',
      ),
      _ShellModule(
        icon: Icons.timer_outlined,
        title: '回合计时器',
        subtitle: '倒计时、思考限时与声效提醒',
      ),
      _ShellModule(
        icon: Icons.collections_bookmark_outlined,
        title: '桌游库与规则',
        subtitle: '收藏管理、人数筛选与速查规则',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('桌游助手'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              elevation: 0,
              color: colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.extension_outlined,
                          size: 32,
                          color: colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '桌游助手',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '跨端空壳工程已就绪，支持 Android、iOS 与 OHOS 三端统一构建。',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Chip(
                      avatar: const Icon(Icons.devices_outlined, size: 18),
                      label: Text('当前运行平台：${_platformLabel()}'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '规划模块',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...plannedModules.map(
              (module) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colorScheme.secondaryContainer,
                      foregroundColor: colorScheme.onSecondaryContainer,
                      child: Icon(module.icon),
                    ),
                    title: Text(module.title),
                    subtitle: Text(module.subtitle),
                    trailing: const Text('待开发'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShellModule {
  const _ShellModule({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}
