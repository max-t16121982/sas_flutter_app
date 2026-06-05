import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/providers.dart';
import 'app_shell_scope.dart';

/// Sidebar Navigation widget for desktop and mobile layout
class SidebarNavigation extends ConsumerWidget {
  const SidebarNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Material (not ColoredBox/Container) so ListTile ink splashes and hover work.
    return Material(
      color: const Color(0xFF1e3c72),
      child: Column(
        children: [
          // Header
          DrawerHeader(
            decoration: BoxDecoration(color: const Color(0xFF1e3c72).withValues(alpha: 0.8)),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.business, color: Colors.white, size: 32),
                  ),
                  const SizedBox(height: 12),
                  const Text('SAS App', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _buildMenuItem(context, icon: Icons.dashboard, label: 'Dashboard', path: '/dashboard'),
                  _buildExpansionTile(
                    icon: Icons.settings,
                    label: 'Masters',
                    children: [
                      _buildSubMenuItem(context, label: 'Session', path: '/masters/session'),
                      _buildSubMenuItem(context, label: 'Account Group', path: '/masters/account-group'),
                      _buildSubMenuItem(context, label: 'Accounts', path: '/masters/accounts'),
                      _buildSubMenuItem(context, label: 'Opening Balance', path: '/masters/opening-balance'),
                      _buildSubMenuItem(context, label: 'Item Group', path: '/masters/item-group'),
                      _buildSubMenuItem(context, label: 'Item Sub Group', path: '/masters/item-sub-group'),
                      _buildSubMenuItem(context, label: 'Items', path: '/masters/items'),
                      _buildSubMenuItem(context, label: 'Category & Tax', path: '/masters/category-tax'),
                      _buildSubMenuItem(context, label: 'HSN/SAC', path: '/masters/hsn-sac'),
                      _buildSubMenuItem(context, label: 'Transporter', path: '/masters/transporter'),
                      _buildSubMenuItem(context, label: 'City Master', path: '/masters/city'),
                      _buildSubMenuItem(context, label: 'Haste Master', path: '/masters/haste'),
                      _buildSubMenuItem(context, label: 'Salesman', path: '/masters/salesman'),
                    ],
                  ),
                  _buildExpansionTile(
                    icon: Icons.shopping_cart,
                    label: 'Purchase',
                    children: [
                      _buildSubMenuItem(context, label: 'Order', path: '/transactions/purchase-order'),
                      _buildSubMenuItem(context, label: 'Challan', path: '/transactions/purchase-challan'),
                      _buildSubMenuItem(context, label: 'Purchase', path: '/transactions/purchase'),
                      _buildSubMenuItem(context, label: 'Return', path: '/transactions/purchase-return'),
                    ],
                  ),
                  _buildExpansionTile(
                    icon: Icons.trending_up,
                    label: 'Sales',
                    children: [
                      _buildSubMenuItem(context, label: 'Order', path: '/transactions/sales-order'),
                      _buildSubMenuItem(context, label: 'Challan', path: '/transactions/sales-challan'),
                      _buildSubMenuItem(context, label: 'Sales', path: '/transactions/sales'),
                      _buildSubMenuItem(context, label: 'Return', path: '/transactions/sales-return'),
                    ],
                  ),
                  _buildExpansionTile(
                    icon: Icons.account_balance_wallet,
                    label: 'Accounting',
                    children: [
                      _buildSubMenuItem(context, label: 'Receipt', path: '/transactions/receipt'),
                      _buildSubMenuItem(context, label: 'Payment', path: '/transactions/payment'),
                      _buildSubMenuItem(context, label: 'Journal', path: '/transactions/journal'),
                      _buildSubMenuItem(context, label: 'Debit Note', path: '/transactions/debit-note'),
                      _buildSubMenuItem(context, label: 'Credit Note', path: '/transactions/credit-note'),
                    ],
                  ),
                  _buildExpansionTile(
                    icon: Icons.inventory_2,
                    label: 'Inventory',
                    children: [
                      _buildSubMenuItem(context, label: 'Grey Purchase', path: '/inventory/grey-purchase'),
                      _buildSubMenuItem(context, label: 'Mill Outward', path: '/inventory/mill-outward'),
                      _buildSubMenuItem(context, label: 'Mill Inward', path: '/inventory/mill-inward'),
                      _buildSubMenuItem(context, label: 'Hand Outward', path: '/inventory/hand-outward'),
                      _buildSubMenuItem(context, label: 'Hand Inward', path: '/inventory/hand-inward'),
                    ],
                  ),
                  _buildExpansionTile(
                    icon: Icons.account_balance,
                    label: 'GST',
                    children: [
                      _buildSubMenuItem(context, label: 'Register', path: '/gst/register'),
                      _buildSubMenuItem(context, label: 'GSTR-1', path: '/gst/gstr1'),
                      _buildSubMenuItem(context, label: 'GSTR-2B', path: '/gst/gstr2b'),
                      _buildSubMenuItem(context, label: 'GSTR-3B', path: '/gst/gstr3b'),
                      _buildSubMenuItem(context, label: 'GSTR-9', path: '/gst/gstr9'),
                      _buildSubMenuItem(context, label: 'E-Way Bill', path: '/gst/eway-bill'),
                      _buildSubMenuItem(context, label: 'E-Invoice', path: '/gst/einvoice'),
                    ],
                  ),
                  _buildExpansionTile(
                    icon: Icons.assessment,
                    label: 'Reports',
                    children: [
                      _buildSubMenuItem(context, label: 'Ledger', path: '/reports/ledger'),
                      _buildSubMenuItem(context, label: 'Trial Balance', path: '/reports/trial-balance'),
                      _buildSubMenuItem(context, label: 'Profit & Loss', path: '/reports/profit-loss'),
                      _buildSubMenuItem(context, label: 'Balance Sheet', path: '/reports/balance-sheet'),
                      _buildSubMenuItem(context, label: 'GST Reports', path: '/reports/gst'),
                      _buildSubMenuItem(context, label: 'Stock Reports', path: '/reports/stock'),
                    ],
                  ),
                ],
              ),
            ),
            // Logout Button
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(authProvider.notifier).logout();
                    context.go('/login');
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                ),
              ),
            ),
          ],
        ),
    );
  }

  Widget _buildMenuItem(BuildContext context, {required IconData icon, required String label, required String path}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white.withValues(alpha: 0.8)),
      title: Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontWeight: FontWeight.w500)),
      onTap: () {
        if (MediaQuery.of(context).size.width < 800) {
          closeNavigationDrawer(context);
        }
        context.go(path);
      },
      hoverColor: Colors.white.withValues(alpha: 0.1),
    );
  }

  Widget _buildExpansionTile({required IconData icon, required String label, required List<Widget> children}) {
    return Theme(
      data: ThemeData.dark().copyWith(
        dividerColor: Colors.transparent,
        expansionTileTheme: const ExpansionTileThemeData(
          iconColor: Colors.white,
          collapsedIconColor: Colors.white70,
          textColor: Colors.white,
          collapsedTextColor: Colors.white,
        ),
      ),
      child: ExpansionTile(
        leading: Icon(icon, color: Colors.white.withValues(alpha: 0.8)),
        title: Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontWeight: FontWeight.w500)),
        iconColor: Colors.white,
        collapsedIconColor: Colors.white.withValues(alpha: 0.8),
        children: children,
      ),
    );
  }

  Widget _buildSubMenuItem(BuildContext context, {required String label, required String path}) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 72, right: 16),
      title: Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
      onTap: () {
        if (MediaQuery.of(context).size.width < 800) {
          closeNavigationDrawer(context);
        }
        context.go(path);
      },
      hoverColor: Colors.white.withValues(alpha: 0.1),
      dense: true,
    );
  }
}

