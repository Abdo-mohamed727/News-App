import 'package:flutter/material.dart';
import 'package:new_app/core/utils/Route/App_Routers.dart';
import 'package:new_app/core/utils/theme/App_Colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(color: AppColors.primary),
            child: Padding(
              padding: EdgeInsets.only(top: size.height * .07, left: 16),
              child: Text(
                'News App',
                style: Theme.of(
                  context,
                ).textTheme.displayMedium!.copyWith(color: AppColors.white),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.of(context).pop();
            },
          ),

          ListTile(
            leading: Icon(Icons.favorite_outlined),
            title: Text('Favourites'),
            onTap: () {
              Navigator.of(context).pushNamed(AppRouts.favourite);
            },
          ),
        ],
      ),
    );
  }
}
