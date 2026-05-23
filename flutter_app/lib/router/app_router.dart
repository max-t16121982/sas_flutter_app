import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../screens/auth/login_screen.dart';
import '../widgets/sidebar_navigation.dart';
import '../screens/company/select_company_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/masters/session_master_screen.dart';
import '../screens/masters/account_group_screen.dart';
import '../screens/masters/accounts_screen.dart';
import '../screens/masters/opening_balance_screen.dart';
import '../screens/masters/item_group_screen.dart';
import '../screens/masters/item_sub_group_screen.dart';
import '../screens/masters/item_master_screen.dart';
import '../screens/masters/category_tax_screen.dart';
import '../screens/masters/hsn_sac_screen.dart';
import '../screens/masters/transporter_screen.dart';
import '../screens/masters/city_master_screen.dart';
import '../screens/masters/haste_master_screen.dart';
import '../screens/masters/salesman_screen.dart';
import '../screens/transactions/purchase/purchase_order_screen.dart';
import '../screens/transactions/purchase/purchase_challan_screen.dart';
import '../screens/transactions/purchase/purchase_screen.dart';
import '../screens/transactions/purchase/purchase_return_screen.dart';
import '../screens/transactions/sales/sales_order_screen.dart';
import '../screens/transactions/sales/sales_challan_screen.dart';
import '../screens/transactions/sales/sales_screen.dart';
import '../screens/transactions/sales/sales_return_screen.dart';
import '../screens/transactions/accounting/receipt_screen.dart';
import '../screens/transactions/accounting/payment_screen.dart';
import '../screens/transactions/accounting/journal_screen.dart';
import '../screens/transactions/accounting/debit_note_screen.dart';
import '../screens/transactions/accounting/credit_note_screen.dart';
import '../screens/inventory/grey_purchase_screen.dart';
import '../screens/inventory/mill_outward_screen.dart';
import '../screens/inventory/mill_inward_screen.dart';
import '../screens/inventory/hand_outward_screen.dart';
import '../screens/inventory/hand_inward_screen.dart';
import '../screens/gst/gst_register_screen.dart';
import '../screens/gst/gstr1_screen.dart';
import '../screens/gst/gstr2b_screen.dart';
import '../screens/gst/gstr3b_screen.dart';
import '../screens/gst/gstr9_screen.dart';
import '../screens/gst/eway_bill_screen.dart';
import '../screens/gst/einvoice_screen.dart';
import '../screens/reports/ledger_screen.dart';
import '../screens/reports/trial_balance_screen.dart';
import '../screens/reports/profit_loss_screen.dart';
import '../screens/reports/balance_sheet_screen.dart';
import '../screens/reports/gst_reports_screen.dart';
import '../screens/reports/stock_reports_screen.dart';
import '../models/models.dart';

/// Global GoRouter provider for the SAS App
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      // ─── Auth ───
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/select-company', builder: (context, state) => const SelectCompanyScreen()),

      // ─── Shell Route for Dashboard & All Screens ───
      ShellRoute(
        builder: (context, state, child) {
          return Scaffold(
            body: Row(
              children: [
                // Persistent Sidebar on Desktop/Tablet
                if (MediaQuery.of(context).size.width >= 800)
                  const SizedBox(width: 250, child: SidebarNavigation()),
                // Main Content Area
                Expanded(child: child),
              ],
            ),
            // Drawer for Mobile
            drawer: MediaQuery.of(context).size.width < 800
                ? const SidebarNavigation()
                : null,
          );
        },
        routes: [
          // ─── Dashboard (receives company + year via extra) ───
          GoRoute(
            path: '/dashboard',
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              if (extra != null) {
                return DashboardScreen(
                  company: extra['company'] as Company,
                  financialYear: extra['financialYear'] as String,
                );
              }
              // Fallback: wait for provider if we just restarted
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            },
          ),

          // ─── Masters ───
          GoRoute(path: '/masters/session', builder: (_, __) => const SessionMasterScreen()),
          GoRoute(path: '/masters/account-group', builder: (_, __) => const AccountGroupScreen()),
          GoRoute(path: '/masters/accounts', builder: (_, __) => const AccountsScreen()),
          GoRoute(path: '/masters/opening-balance', builder: (_, __) => const OpeningBalanceScreen()),
          GoRoute(path: '/masters/item-group', builder: (_, __) => const ItemGroupScreen()),
          GoRoute(path: '/masters/item-sub-group', builder: (_, __) => const ItemSubGroupScreen()),
          GoRoute(path: '/masters/items', builder: (_, __) => const ItemMasterScreen()),
          GoRoute(path: '/masters/category-tax', builder: (_, __) => const CategoryTaxScreen()),
          GoRoute(path: '/masters/hsn-sac', builder: (_, __) => const HsnSacScreen()),
          GoRoute(path: '/masters/transporter', builder: (_, __) => const TransporterScreen()),
          GoRoute(path: '/masters/city', builder: (_, __) => const CityMasterScreen()),
          GoRoute(path: '/masters/haste', builder: (_, __) => const HasteMasterScreen()),
          GoRoute(path: '/masters/salesman', builder: (_, __) => const SalesmanScreen()),

          // ─── Purchase Transactions ───
          GoRoute(path: '/transactions/purchase-order', builder: (_, __) => const PurchaseOrderScreen()),
          GoRoute(path: '/transactions/purchase-challan', builder: (_, __) => const PurchaseChallanScreen()),
          GoRoute(path: '/transactions/purchase', builder: (_, __) => const PurchaseScreen()),
          GoRoute(path: '/transactions/purchase-return', builder: (_, __) => const PurchaseReturnScreen()),

          // ─── Sales Transactions ───
          GoRoute(path: '/transactions/sales-order', builder: (_, __) => const SalesOrderScreen()),
          GoRoute(path: '/transactions/sales-challan', builder: (_, __) => const SalesChallanScreen()),
          GoRoute(path: '/transactions/sales', builder: (_, __) => const SalesScreen()),
          GoRoute(path: '/transactions/sales-return', builder: (_, __) => const SalesReturnScreen()),

          // ─── Accounting Transactions ───
          GoRoute(path: '/transactions/receipt', builder: (_, __) => const ReceiptScreen()),
          GoRoute(path: '/transactions/payment', builder: (_, __) => const PaymentScreen()),
          GoRoute(path: '/transactions/journal', builder: (_, __) => const JournalScreen()),
          GoRoute(path: '/transactions/debit-note', builder: (_, __) => const DebitNoteScreen()),
          GoRoute(path: '/transactions/credit-note', builder: (_, __) => const CreditNoteScreen()),

          // ─── Inventory ───
          GoRoute(path: '/inventory/grey-purchase', builder: (_, __) => const GreyPurchaseScreen()),
          GoRoute(path: '/inventory/mill-outward', builder: (_, __) => const MillOutwardScreen()),
          GoRoute(path: '/inventory/mill-inward', builder: (_, __) => const MillInwardScreen()),
          GoRoute(path: '/inventory/hand-outward', builder: (_, __) => const HandOutwardScreen()),
          GoRoute(path: '/inventory/hand-inward', builder: (_, __) => const HandInwardScreen()),

          // ─── GST ───
          GoRoute(path: '/gst/register', builder: (_, __) => const GstRegisterScreen()),
          GoRoute(path: '/gst/gstr1', builder: (_, __) => const Gstr1Screen()),
          GoRoute(path: '/gst/gstr2b', builder: (_, __) => const Gstr2bScreen()),
          GoRoute(path: '/gst/gstr3b', builder: (_, __) => const Gstr3bScreen()),
          GoRoute(path: '/gst/gstr9', builder: (_, __) => const Gstr9Screen()),
          GoRoute(path: '/gst/eway-bill', builder: (_, __) => const EwayBillScreen()),
          GoRoute(path: '/gst/einvoice', builder: (_, __) => const EinvoiceScreen()),

          // ─── Reports ───
          GoRoute(path: '/reports/ledger', builder: (_, __) => const LedgerScreen()),
          GoRoute(path: '/reports/trial-balance', builder: (_, __) => const TrialBalanceScreen()),
          GoRoute(path: '/reports/profit-loss', builder: (_, __) => const ProfitLossScreen()),
          GoRoute(path: '/reports/balance-sheet', builder: (_, __) => const BalanceSheetScreen()),
          GoRoute(path: '/reports/gst', builder: (_, __) => const GstReportsScreen()),
          GoRoute(path: '/reports/stock', builder: (_, __) => const StockReportsScreen()),
        ],
      ),
    ],
  );
});
