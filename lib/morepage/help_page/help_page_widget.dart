import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'help_page_model.dart';
export 'help_page_model.dart';

class HelpPageWidget extends StatefulWidget {
  const HelpPageWidget({super.key});

  static String routeName = 'HelpPage';
  static String routePath = '/helpPage';

  @override
  State<HelpPageWidget> createState() => _HelpPageWidgetState();
}

class _HelpPageWidgetState extends State<HelpPageWidget> {
  late HelpPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelpPageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFFBFBFB),
        appBar: AppBar(
          backgroundColor: Color(0xFFD4F4E4),
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF003829),
              size: 30.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'Help',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.interTight(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: Color(0xFF003829),
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
                  child: AutoSizeText(
                    '1. Getting Started\n\nCreating an Account\nHow to sign up, verify your email (if any), and log in.\n\nSetting Up Your Profile\nAdding name, preferred currency, and starting balance.\n\nDashboard Overview\nExplains the layout: quick summary, recent transactions, budget overview, and reports.\n\n2. Managing Transactions\n\nAdding a Transaction\nStep-by-step: choose income or expense, enter amount, category, date, and optional note.\n\nEditing or Deleting a Transaction\nInstructions to modify incorrect entries.\n\nRecurring Transactions\nHow to automate regular expenses or income (like salary, rent, subscriptions).\n\n3. Categories & Budgets\n\nCreating Custom Categories\nAdd, rename, or delete categories like Food, Transportation, Bills.\n\nSetting Monthly Budgets\nDefine spending limits per category or overall.\n\nTracking Progress\nHow budget bars and notifications work when you’re near the limit.\n\n4. Reports & Analytics\n\nSpending Insights\nView total spending by category, day, or week.\n\nIncome vs. Expense Chart\nInterpret visual summaries.\n\nExporting Reports\nHow to download data as CSV or PDF.\n\n5. Backup & Sync\n\nCloud Sync\nExplanation of auto-sync (if connected to an account).\n\nManual Backup\nHow to export local data and restore it.\n\n6. Security & Privacy\n\nData Encryption\nWhat’s encrypted and what isn’t.\n\nLocal Storage Option\nIf users can keep data offline.\n\nForgot Password / PIN Reset\nRecovery steps.\n\n7. Troubleshooting\n\nApp crashes or won’t open\n\nTransactions not saving\n\nWrong totals showing up\n\nBudget not updating\nEach with short fix guides or “Contact Support” fallback.\n\n8. Contact Support\n\nEmail: support@pockettrack.app\n\nIn-App Support Form: describe issue, attach screenshot.\n\nResponse Time: within 24–48 hours.\n',
                    textAlign: TextAlign.justify,
                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                          color: Colors.black,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
