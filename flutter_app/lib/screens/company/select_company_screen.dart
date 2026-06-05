import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/providers.dart';
import '../auth/login_screen.dart';

/// Professional "Select Company" Screen
/// Displays available companies using a custom high-fidelity responsive layout.
/// Inspires a modern desktop/web accounting interface.
class SelectCompanyScreen extends ConsumerStatefulWidget {
  const SelectCompanyScreen({super.key});

  @override
  ConsumerState<SelectCompanyScreen> createState() => _SelectCompanyScreenState();
}

class _SelectCompanyScreenState extends ConsumerState<SelectCompanyScreen> {
  // Store local hover state for rows (desktop/web convenience)
  int? _hoveredIndex;

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final companyState = ref.watch(companySelectionProvider);
    final isMobile = MediaQuery.of(context).size.width < 600;

    // Safety fallback: Redirect if not authenticated
    if (!auth.isAuthenticated || auth.user == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline, size: 64, color: Color(0xFF1e3c72)),
              const SizedBox(height: 16),
              const Text(
                'Session expired or not authenticated.',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                icon: const Icon(Icons.login),
                label: const Text('Back to Login'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1e3c72),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        // AppBar passes loose max-width to title; constrain explicitly so Row can shrink.
        title: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              child: Row(
                children: [
                  const Icon(Icons.business_center, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Select Company',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 16 : 20,
                        letterSpacing: 0.5,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        elevation: 4,
        backgroundColor: const Color(0xFF1e3c72),
        foregroundColor: Colors.white,
        // User name is shown in the body; hide app bar actions on narrow widths so the title has room.
        actions: [
          if (!isMobile)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Chip(
                avatar: CircleAvatar(
                  backgroundColor: const Color(0xFF2a5298),
                  child: Text(
                    auth.user!.name[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
                label: Text(
                  auth.user!.name,
                  style: const TextStyle(
                    color: Color(0xFF1e3c72),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                backgroundColor: Colors.white.withValues(alpha: 0.95),
                side: BorderSide.none,
                padding: EdgeInsets.zero,
              ),
            ),
        ],
      ),
      body: Container(
        color: const Color(0xFFF4F6F9),
        child: Column(
          children: [
            // Top Section (Information & Dropdown)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back, ${auth.user?.name}!',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1e3c72),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Choose a company and financial year to proceed to your dashboard.',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Financial Year Dropdown
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Financial Year',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1e3c72),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: const Color(0xFF1e3c72).withValues(alpha: 0.3), width: 1.5),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: companyState.selectedFinancialYear,
                            icon: const Icon(Icons.calendar_today, size: 16, color: Color(0xFF1e3c72)),
                            style: const TextStyle(
                              color: Color(0xFF1e3c72),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            onChanged: (value) {
                              if (value != null) {
                                ref.read(companySelectionProvider.notifier).selectFinancialYear(value);
                              }
                            },
                            items: const [
                              DropdownMenuItem(value: '2025-2026', child: Text('2025-2026  ')),
                              DropdownMenuItem(value: '2026-2027', child: Text('2026-2027  ')),
                              DropdownMenuItem(value: '2027-2028', child: Text('2027-2028  ')),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Middle Section: Table / List
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: companyState.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1e3c72)),
                            ),
                          )
                        : companyState.allCompanies.isEmpty
                            ? Center(
                                child: Text(
                                  'No companies available',
                                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                                ),
                              )
                            : isMobile
                                ? _buildMobileListView(companyState)
                                : _buildDesktopTableView(companyState),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActions(context, companyState, auth.user!.id),
    );
  }

  // Mobile-Optimized List View (Premium card style with visual cues)
  Widget _buildMobileListView(CompanySelectionState companyState) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: companyState.allCompanies.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final company = companyState.allCompanies[index];
        final isSelected = companyState.selectedCompany?.id == company.id;

        return InkWell(
          onTap: () {
            ref.read(companySelectionProvider.notifier).selectCompany(company);
          },
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1e3c72).withValues(alpha: 0.06) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? const Color(0xFF1e3c72) : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFF1e3c72).withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : null,
            ),
            child: Row(
              children: [
                // SR.NO Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF1e3c72) : Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    (index + 1).toString().padLeft(3, '0'),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[800],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Company Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        company.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? const Color(0xFF1e3c72) : Colors.black87,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Division: ${company.division}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                // Selected Radio Indicator
                Icon(
                  isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                  color: isSelected ? const Color(0xFF1e3c72) : Colors.grey[400],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Desktop/Tablet-Optimized Table View (Professional high-fidelity DataTable representation)
  Widget _buildDesktopTableView(CompanySelectionState companyState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Table Header
        Container(
          color: const Color(0xFF1e3c72).withValues(alpha: 0.04),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Text(
                  'SR.NO',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800], fontSize: 13),
                ),
              ),
              Expanded(
                flex: 6,
                child: Text(
                  'COMPANY',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800], fontSize: 13),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  'DIVISION',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey[800], fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1),

        // Table Rows
        Expanded(
          child: ListView.separated(
            itemCount: companyState.allCompanies.length,
            separatorBuilder: (_, __) => const Divider(height: 1, thickness: 1),
            itemBuilder: (context, index) {
              final company = companyState.allCompanies[index];
              final isSelected = companyState.selectedCompany?.id == company.id;
              final isHovered = _hoveredIndex == index;

              return MouseRegion(
                onEnter: (_) => setState(() => _hoveredIndex = index),
                onExit: (_) => setState(() => _hoveredIndex = null),
                child: InkWell(
                  onTap: () {
                    ref.read(companySelectionProvider.notifier).selectCompany(company);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    color: isSelected
                        ? const Color(0xFF1e3c72).withValues(alpha: 0.08)
                        : isHovered
                            ? Colors.grey[50]
                            : Colors.white,
                    child: Row(
                      children: [
                        // SR.NO Cell
                        Expanded(
                          flex: 1,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF1e3c72) : Colors.grey[200],
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                (index + 1).toString().padLeft(3, '0'),
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.grey[800],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ),
                        
                        // Company Cell
                        Expanded(
                          flex: 6,
                          child: Text(
                            company.name,
                            style: TextStyle(
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                              color: isSelected ? const Color(0xFF1e3c72) : Colors.black87,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        
                        // Division Cell
                        Expanded(
                          flex: 3,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF2a5298).withValues(alpha: 0.1)
                                      : Colors.grey[100],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF2a5298).withValues(alpha: 0.2)
                                        : Colors.grey[300]!,
                                  ),
                                ),
                                child: Text(
                                  company.division,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? const Color(0xFF1e3c72) : Colors.grey[700],
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              
                              // Tick indicator on selection
                              if (isSelected)
                                const Padding(
                                  padding: EdgeInsets.only(right: 16),
                                  child: Icon(Icons.check_circle, color: Color(0xFF1e3c72), size: 20),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Sleek Bottom Actions Bar with Exit/Select Button Logic
  Widget _buildBottomActions(
    BuildContext context,
    CompanySelectionState companyState,
    int userId,
  ) {
    final isSelected = companyState.selectedCompany != null;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Exit Button
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(authProvider.notifier).logout();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text(
                  'Exit',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.red),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.red, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Select Button (passing selection details explicitly as requested)
            Expanded(
              child: ElevatedButton.icon(
                onPressed: !isSelected
                    ? null
                    : () async {
                        final notifier = ref.read(companySelectionProvider.notifier);
                        final success = await notifier.confirmSelection(userId);

                        if (success && context.mounted) {
                          context.go(
                            '/dashboard',
                            extra: {
                              'company': companyState.selectedCompany!,
                              'financialYear': companyState.selectedFinancialYear,
                            },
                          );
                        }
                      },
                icon: const Icon(Icons.check_circle_outline, color: Colors.white),
                label: const Text(
                  'Select',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1e3c72),
                  disabledBackgroundColor: Colors.grey[300],
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: isSelected ? 4 : 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
