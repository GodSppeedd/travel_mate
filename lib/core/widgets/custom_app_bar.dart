import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:travel_mate/core/constants/currency_list.dart';
import 'package:travel_mate/core/state/currency_controller.dart';
import 'package:travel_mate/core/navigation/app_navigation.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onMenuTap;

  const CustomAppBar({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: CurrencyController.selectedCurrency,
      builder: (context, selectedCurrency, _) {
        return AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          titleSpacing: 16,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 30,
                width: 30,
                child: SvgPicture.asset(
                  "assets/images/logos/logo.svg",
                  height: 100,

                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 18),

              /// 🔹 Membership Badge
              InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () => AppNavigation.goToBBPass(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.workspace_premium,
                        size: 16,
                        color: Colors.amber,
                      ),
                      SizedBox(width: 6),
                      Text(
                        "BB-Pass Membership",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              /// 🔹 Currency Dropdown (Styled Minimal)
              DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCurrency,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: Colors.black,
                  ),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  items: currencies.map((currency) {
                    return DropdownMenuItem(
                      value: currency,
                      child: Text(currency),
                    );
                  }).toList(),
                  onChanged: (value) {
                    CurrencyController.selectedCurrency.value = value!;
                  },
                ),
              ),

              const SizedBox(width: 8),

              /// 🔹 Menu Icon
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.black),
                onPressed: onMenuTap,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
