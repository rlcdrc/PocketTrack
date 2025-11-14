import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'account_details_page_model.dart';
export 'account_details_page_model.dart';

class AccountDetailsPageWidget extends StatefulWidget {
  const AccountDetailsPageWidget({super.key});

  static String routeName = 'AccountDetailsPage';
  static String routePath = '/accountDetailsPage';

  @override
  State<AccountDetailsPageWidget> createState() =>
      _AccountDetailsPageWidgetState();
}

class _AccountDetailsPageWidgetState extends State<AccountDetailsPageWidget> {
  late AccountDetailsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AccountDetailsPageModel());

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [],
          ),
        ),
      ),
    );
  }
}
