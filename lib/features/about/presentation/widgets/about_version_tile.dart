import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutVersionTile extends StatelessWidget {
  const AboutVersionTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (
        context,
        snapshot,
      ) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const ListTile(
            leading: Icon(
              Icons.info_outline,
            ),
            title: Text('Version'),
            trailing: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            ),
          );
        }

        if (snapshot.hasError ||
            !snapshot.hasData) {
          return const ListTile(
            leading: Icon(
              Icons.info_outline,
            ),
            title: Text('Version'),
            trailing: Text('Unknown'),
          );
        }

        final packageInfo = snapshot.data!;

        return ListTile(
          leading: const Icon(
            Icons.info_outline,
          ),

          title: const Text(
            'Version',
          ),

          subtitle: Text(
            packageInfo.packageName,
          ),

          trailing: Text(
            '${packageInfo.version}+${packageInfo.buildNumber}',
            style: Theme.of(context)
                .textTheme
                .bodyMedium,
          ),
        );
      },
    );
  }
}