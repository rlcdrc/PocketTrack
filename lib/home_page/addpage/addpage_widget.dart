import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'addpage_model.dart';
export 'addpage_model.dart';

class AddpageWidget extends StatefulWidget {
  const AddpageWidget({super.key});

  static String routeName = 'Addpage';
  static String routePath = '/addpage';

  @override
  State<AddpageWidget> createState() => _AddpageWidgetState();
}

class _AddpageWidgetState extends State<AddpageWidget> {
  late AddpageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddpageModel());

    _model.numberInputTextFieldTextController ??= TextEditingController();
    _model.numberInputTextFieldFocusNode ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return StreamBuilder<UsersRecord>(
      stream: UsersRecord.getDocument(currentUserReference!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }

        final addpageUsersRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: Color(0xFFD4F4E4),
              automaticallyImplyLeading: false,
              title: Text(
                'Add Transaction',
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: GoogleFonts.interTight(
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .fontStyle,
                      ),
                      color: Color(0xFF003829),
                      fontSize: 22.0,
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .fontWeight,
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
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFCFE4D9), Colors.white],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              FFAppState().isIncomeSelected = true;
                              safeSetState(() {});
                            },
                            text: 'New Income',
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FFAppState().isIncomeSelected
                                  ? Color(0xFF1CA380)
                                  : Color(0xFFD4F4E4),
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FFAppState().isIncomeSelected
                                        ? Colors.white
                                        : Color(0xFF1CA380),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                              elevation: 0.0,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              FFAppState().isIncomeSelected = false;
                              safeSetState(() {});
                            },
                            text: 'New Expenses',
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FFAppState().isIncomeSelected
                                  ? Color(0xFFD4F4E4)
                                  : Color(0xFF1CA380),
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FFAppState().isIncomeSelected
                                        ? Color(0xFF1CA380)
                                        : Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                              elevation: 0.0,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          10.0, 12.0, 10.0, 12.0),
                      child: Container(
                        width: 350.0,
                        child: TextFormField(
                          controller: _model.numberInputTextFieldTextController,
                          focusNode: _model.numberInputTextFieldFocusNode,
                          onChanged: (_) => EasyDebounce.debounce(
                            '_model.numberInputTextFieldTextController',
                            Duration(milliseconds: 2000),
                            () async {
                              FFAppState().currentAmountInput = double.parse(
                                  _model
                                      .numberInputTextFieldTextController.text);
                              safeSetState(() {});
                            },
                          ),
                          autofocus: false,
                          enabled: true,
                          textCapitalization: TextCapitalization.none,
                          obscureText: false,
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'Amount',
                            labelStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          cursorColor: Colors.black,
                          enableInteractiveSelection: true,
                          validator: _model
                              .numberInputTextFieldTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [
                            if (!isAndroid && !isiOS)
                              TextInputFormatter.withFunction(
                                  (oldValue, newValue) {
                                return TextEditingValue(
                                  selection: newValue.selection,
                                  text: newValue.text.toCapitalization(
                                      TextCapitalization.none),
                                );
                              }),
                            FilteringTextInputFormatter.allow(RegExp('[0-9]'))
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 12.0),
                      child: Container(
                        width: 350.0,
                        child: TextFormField(
                          controller: _model.textController2,
                          focusNode: _model.textFieldFocusNode1,
                          autofocus: false,
                          enabled: true,
                          obscureText: false,
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'Label',
                            labelStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          cursorColor: Colors.black,
                          enableInteractiveSelection: true,
                          validator: _model.textController2Validator
                              .asValidator(context),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                      child: Container(
                        width: 350.0,
                        child: TextFormField(
                          controller: _model.textController3,
                          focusNode: _model.textFieldFocusNode2,
                          autofocus: false,
                          enabled: true,
                          obscureText: false,
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: 'Notes',
                            labelStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.black,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: FlutterFlowTheme.of(context).error,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                          cursorColor: Colors.black,
                          enableInteractiveSelection: true,
                          validator: _model.textController3Validator
                              .asValidator(context),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(50.0, 5.0, 0.0, 0.0),
                        child: Text(
                          'From Account',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.roboto(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF747875),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  50.0, 5.0, 0.0, 5.0),
                              child: FlutterFlowChoiceChips(
                                options: [
                                  ChipData('Visa'),
                                  ChipData('Mastercard'),
                                  ChipData('Cash')
                                ],
                                onChanged: (val) async {
                                  safeSetState(() => _model.choiceChipsValue =
                                      val?.firstOrNull);
                                  FFAppState().selectedAccount =
                                      _model.choiceChipsValue!;
                                  safeSetState(() {});
                                },
                                selectedChipStyle: ChipStyle(
                                  backgroundColor: Color(0xFF1CA380),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor: Colors.white,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                unselectedChipStyle: ChipStyle(
                                  backgroundColor: Colors.white,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  iconColor: Color(0xFF57636C),
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                chipSpacing: 8.0,
                                rowSpacing: 8.0,
                                multiselect: false,
                                initialized: _model.choiceChipsValue != null,
                                alignment: WrapAlignment.start,
                                controller:
                                    _model.choiceChipsValueController ??=
                                        FormFieldController<List<String>>(
                                  [FFAppState().selectedAccount],
                                ),
                                wrapped: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(50.0, 3.0, 0.0, 0.0),
                        child: Text(
                          'From Category',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.roboto(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF747875),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(5.0, 5.0, 5.0, 12.0),
                        child: Wrap(
                          spacing: 25.0,
                          runSpacing: 15.0,
                          alignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.start,
                          direction: Axis.horizontal,
                          runAlignment: WrapAlignment.start,
                          verticalDirection: VerticalDirection.down,
                          clipBehavior: Clip.none,
                          children: [
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor: FFAppState().selectedCategory == 'Car'
                                  ? Color(0xFFFF8C21)
                                  : Colors.white,
                              icon: Icon(
                                Icons.directions_car_sharp,
                                color: FFAppState().selectedCategory == 'Car'
                                    ? Colors.white
                                    : Color(0xFFFF8C21),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Car';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor: FFAppState().selectedCategory == 'Food'
                                  ? Color(0xFF50D244)
                                  : Colors.white,
                              icon: Icon(
                                Icons.fastfood_sharp,
                                color: FFAppState().selectedCategory == 'Food'
                                    ? Colors.white
                                    : Color(0xFF50D244),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Food';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor: FFAppState().selectedCategory == 'Gift'
                                  ? Color(0xFF0076E3)
                                  : Colors.white,
                              icon: FaIcon(
                                FontAwesomeIcons.gift,
                                color: FFAppState().selectedCategory == 'Gift'
                                    ? Colors.white
                                    : Color(0xFF0076E3),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Gift';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor:
                                  FFAppState().selectedCategory == 'Health'
                                      ? Color(0xFF1ABF97)
                                      : Colors.white,
                              icon: FaIcon(
                                FontAwesomeIcons.stethoscope,
                                color: FFAppState().selectedCategory == 'Health'
                                    ? Colors.white
                                    : Color(0xFF1ABF97),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Health';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor:
                                  FFAppState().selectedCategory == 'Clothes'
                                      ? Color(0xFFA854EA)
                                      : Colors.white,
                              icon: FaIcon(
                                FontAwesomeIcons.socks,
                                color:
                                    FFAppState().selectedCategory == 'Clothes'
                                        ? Colors.white
                                        : Color(0xFFA854EA),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Clothes';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor:
                                  FFAppState().selectedCategory == 'Donation'
                                      ? Color(0xFFFF7AE2)
                                      : Colors.white,
                              icon: FaIcon(
                                FontAwesomeIcons.donate,
                                color:
                                    FFAppState().selectedCategory == 'Donation'
                                        ? Colors.white
                                        : Color(0xFFFF7AE2),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Donation';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor:
                                  FFAppState().selectedCategory == 'Beauty'
                                      ? Color(0xFF5E957D)
                                      : Colors.white,
                              icon: Icon(
                                Icons.face_3_sharp,
                                color: FFAppState().selectedCategory == 'Beauty'
                                    ? Colors.white
                                    : Color(0xFF5E957D),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Beauty';
                                safeSetState(() {});
                              },
                            ),
                            FlutterFlowIconButton(
                              borderColor: Color(0xFFD3D3D3),
                              borderRadius: 100.0,
                              borderWidth: 2.0,
                              buttonSize: 60.0,
                              fillColor: FFAppState().selectedCategory == 'Home'
                                  ? Color(0xFFFF5843)
                                  : Colors.white,
                              icon: Icon(
                                Icons.house,
                                color: FFAppState().selectedCategory == 'Home'
                                    ? Colors.white
                                    : Color(0xFFFF5843),
                                size: 30.0,
                              ),
                              onPressed: () async {
                                FFAppState().selectedCategory = 'Home';
                                safeSetState(() {});
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 5.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            if (FFAppState().isIncomeSelected == true) {
                              if (functions.needsMonthlyReset(
                                  addpageUsersRecord.earningLastReset)!) {
                                await addpageUsersRecord.reference
                                    .update(createUsersRecordData(
                                  cashEarningTotal:
                                      addpageUsersRecord.cashEarningTotal,
                                  visaEarningTotal:
                                      addpageUsersRecord.visaEarningTotal,
                                  mastercardEarningTotal:
                                      addpageUsersRecord.mastercardEarningTotal,
                                  earningLastReset: getCurrentTimestamp,
                                ));
                                if (FFAppState().selectedAccount == 'Cash') {
                                  await addpageUsersRecord.reference.update({
                                    ...mapToFirestore(
                                      {
                                        'cash_balance': FieldValue.increment(
                                            double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text)),
                                        'cash_earning_total': FieldValue
                                            .increment(double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text)),
                                      },
                                    ),
                                  });

                                  await TransactionsRecord.collection
                                      .doc()
                                      .set({
                                    ...createTransactionsRecordData(
                                      amount: int.tryParse(_model
                                          .numberInputTextFieldTextController
                                          .text),
                                      category: FFAppState().selectedCategory,
                                      uid: addpageUsersRecord.reference.id,
                                      account: FFAppState().selectedAccount,
                                      transactionType: 'Income',
                                      isIncome: /* NOT RECOMMENDED */
                                          _model.textController2.text == 'true',
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'timestamp':
                                            FieldValue.serverTimestamp(),
                                      },
                                    ),
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'New Cash Income Added!',
                                        style: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .secondary,
                                    ),
                                  );
                                } else {
                                  if (FFAppState().selectedAccount == 'Visa') {
                                    await addpageUsersRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'visa_balance': FieldValue.increment(
                                              double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text)),
                                          'visa_earning_total': FieldValue
                                              .increment(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text)),
                                        },
                                      ),
                                    });

                                    await TransactionsRecord.collection
                                        .doc()
                                        .set({
                                      ...createTransactionsRecordData(
                                        amount: int.tryParse(_model
                                            .numberInputTextFieldTextController
                                            .text),
                                        category: FFAppState().selectedCategory,
                                        uid: addpageUsersRecord.reference.id,
                                        account: FFAppState().selectedAccount,
                                        transactionType: 'Income',
                                        label: _model.textController2.text,
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'timestamp':
                                              FieldValue.serverTimestamp(),
                                        },
                                      ),
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'New Visa Income Added!',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  } else {
                                    if (FFAppState().selectedAccount ==
                                        'Mastercard') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'mastercard_balance': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                            'mastercard_earning_total': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                          },
                                        ),
                                      });

                                      await TransactionsRecord.collection
                                          .doc()
                                          .set({
                                        ...createTransactionsRecordData(
                                          amount: int.tryParse(_model
                                              .numberInputTextFieldTextController
                                              .text),
                                          category:
                                              FFAppState().selectedCategory,
                                          uid: addpageUsersRecord.reference.id,
                                          account: FFAppState().selectedAccount,
                                          transactionType: 'Income',
                                          label: _model.textController2.text,
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'timestamp':
                                                FieldValue.serverTimestamp(),
                                          },
                                        ),
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'New Mastercard Income Added!',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'no accounts selectes',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    }
                                  }
                                }
                              } else {
                                await addpageUsersRecord.reference
                                    .update(createUsersRecordData(
                                  cashEarningTotal:
                                      addpageUsersRecord.cashEarningTotal,
                                  visaEarningTotal:
                                      addpageUsersRecord.visaEarningTotal,
                                  mastercardEarningTotal:
                                      addpageUsersRecord.mastercardEarningTotal,
                                  earningLastReset: getCurrentTimestamp,
                                ));
                                if (FFAppState().selectedAccount == 'Cash') {
                                  await addpageUsersRecord.reference.update({
                                    ...mapToFirestore(
                                      {
                                        'cash_balance': FieldValue.increment(
                                            double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text)),
                                        'cash_earning_total': FieldValue
                                            .increment(double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text)),
                                      },
                                    ),
                                  });

                                  await TransactionsRecord.collection
                                      .doc()
                                      .set({
                                    ...createTransactionsRecordData(
                                      amount: int.tryParse(_model
                                          .numberInputTextFieldTextController
                                          .text),
                                      category: FFAppState().selectedCategory,
                                      uid: addpageUsersRecord.reference.id,
                                      account: FFAppState().selectedAccount,
                                      transactionType: 'Income',
                                      label: _model.textController2.text,
                                      notes: _model.textController3.text,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'timestamp':
                                            FieldValue.serverTimestamp(),
                                      },
                                    ),
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'New Cash Income Added!',
                                        style: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .secondary,
                                    ),
                                  );
                                } else {
                                  if (FFAppState().selectedAccount == 'Visa') {
                                    await addpageUsersRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'visa_balance': FieldValue.increment(
                                              double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text)),
                                          'visa_earning_total': FieldValue
                                              .increment(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text)),
                                        },
                                      ),
                                    });

                                    await TransactionsRecord.collection
                                        .doc()
                                        .set({
                                      ...createTransactionsRecordData(
                                        amount: int.tryParse(_model
                                            .numberInputTextFieldTextController
                                            .text),
                                        category: FFAppState().selectedCategory,
                                        uid: addpageUsersRecord.reference.id,
                                        account: FFAppState().selectedAccount,
                                        transactionType: 'Income',
                                        label: _model.textController2.text,
                                        notes: _model.textController3.text,
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'timestamp':
                                              FieldValue.serverTimestamp(),
                                        },
                                      ),
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'New Visa Income Added!',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  } else {
                                    if (FFAppState().selectedAccount ==
                                        'Mastercard') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'mastercard_balance': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                            'mastercard_earning_total': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                          },
                                        ),
                                      });

                                      await TransactionsRecord.collection
                                          .doc()
                                          .set({
                                        ...createTransactionsRecordData(
                                          amount: int.tryParse(_model
                                              .numberInputTextFieldTextController
                                              .text),
                                          category:
                                              FFAppState().selectedCategory,
                                          uid: addpageUsersRecord.reference.id,
                                          account: FFAppState().selectedAccount,
                                          transactionType: 'Income',
                                          label: _model.textController2.text,
                                          notes: _model.textController3.text,
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'timestamp':
                                                FieldValue.serverTimestamp(),
                                          },
                                        ),
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'New Mastercard Income Added!',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'no accounts selectes',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    }
                                  }
                                }
                              }
                            } else {
                              if (functions.needsMonthlyReset(
                                  addpageUsersRecord.expenseLastReset)!) {
                                await addpageUsersRecord.reference
                                    .update(createUsersRecordData(
                                  carExpenseTotal:
                                      addpageUsersRecord.carExpenseTotal,
                                  foodExpenseTotal:
                                      addpageUsersRecord.foodExpenseTotal,
                                  giftExpenseTotal:
                                      addpageUsersRecord.giftExpenseTotal,
                                  healthExpenseTotal:
                                      addpageUsersRecord.healthExpenseTotal,
                                  clothesExpenseTotal:
                                      addpageUsersRecord.clothesExpenseTotal,
                                  donationExpenseTotal:
                                      addpageUsersRecord.donationExpenseTotal,
                                  beautyExpenseTotal:
                                      addpageUsersRecord.beautyExpenseTotal,
                                  homeExpenseTotal:
                                      addpageUsersRecord.homeExpenseTotal,
                                  expenseLastReset: getCurrentTimestamp,
                                ));
                                if (FFAppState().selectedAccount == 'Cash') {
                                  await addpageUsersRecord.reference.update({
                                    ...mapToFirestore(
                                      {
                                        'cash_balance': FieldValue.increment(
                                            -(double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text))),
                                        'cash_earning_total': FieldValue
                                            .increment(-(double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text))),
                                      },
                                    ),
                                  });
                                  if (_model.choiceChipsValue == 'Car') {
                                    await addpageUsersRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'car_expense_total': FieldValue
                                              .increment(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text)),
                                        },
                                      ),
                                    });
                                  } else {
                                    if (_model.choiceChipsValue == 'Food') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'food_expense_total': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                          },
                                        ),
                                      });
                                    } else {
                                      if (_model.choiceChipsValue == 'Gift') {
                                        await addpageUsersRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'gift_expense_total': FieldValue
                                                  .increment(double.parse(_model
                                                      .numberInputTextFieldTextController
                                                      .text)),
                                            },
                                          ),
                                        });
                                      } else {
                                        if (_model.choiceChipsValue ==
                                            'Health') {
                                          await addpageUsersRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'health_expense_total':
                                                    FieldValue.increment(
                                                        double.parse(_model
                                                            .numberInputTextFieldTextController
                                                            .text)),
                                              },
                                            ),
                                          });
                                        } else {
                                          if (_model.choiceChipsValue ==
                                              'Clothes') {
                                            await addpageUsersRecord.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'clothes_expense_total':
                                                      FieldValue.increment(
                                                          double.parse(_model
                                                              .numberInputTextFieldTextController
                                                              .text)),
                                                },
                                              ),
                                            });
                                          } else {
                                            if (_model.choiceChipsValue ==
                                                'Donation') {
                                              await addpageUsersRecord.reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'donation_expense_total':
                                                        FieldValue.increment(
                                                            double.parse(_model
                                                                .numberInputTextFieldTextController
                                                                .text)),
                                                  },
                                                ),
                                              });
                                            } else {
                                              if (_model.choiceChipsValue ==
                                                  'Beauty') {
                                                await addpageUsersRecord
                                                    .reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'beauty_expense_total':
                                                          FieldValue.increment(
                                                              double.parse(_model
                                                                  .numberInputTextFieldTextController
                                                                  .text)),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (_model.choiceChipsValue ==
                                                    'Home') {
                                                  await addpageUsersRecord
                                                      .reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'home_expense_total':
                                                            FieldValue.increment(
                                                                double.parse(_model
                                                                    .numberInputTextFieldTextController
                                                                    .text)),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'no category was selected',
                                                        style: TextStyle(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                        ),
                                                      ),
                                                      duration: Duration(
                                                          milliseconds: 4000),
                                                      backgroundColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                    ),
                                                  );
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }

                                  await TransactionsRecord.collection
                                      .doc()
                                      .set({
                                    ...createTransactionsRecordData(
                                      amount: int.tryParse(_model
                                          .numberInputTextFieldTextController
                                          .text),
                                      category: FFAppState().selectedCategory,
                                      uid: addpageUsersRecord.reference.id,
                                      account: FFAppState().selectedAccount,
                                      transactionType: 'Income',
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'timestamp':
                                            FieldValue.serverTimestamp(),
                                      },
                                    ),
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'New Cash Income Added!',
                                        style: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .secondary,
                                    ),
                                  );
                                } else {
                                  if (FFAppState().selectedAccount == 'Visa') {
                                    await addpageUsersRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'visa_balance': FieldValue.increment(
                                              -(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text))),
                                          'visa_earning_total': FieldValue
                                              .increment(-(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text))),
                                        },
                                      ),
                                    });
                                    if (_model.choiceChipsValue == 'Car') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'car_expense_total': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                          },
                                        ),
                                      });
                                    } else {
                                      if (_model.choiceChipsValue == 'Food') {
                                        await addpageUsersRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'food_expense_total': FieldValue
                                                  .increment(double.parse(_model
                                                      .numberInputTextFieldTextController
                                                      .text)),
                                            },
                                          ),
                                        });
                                      } else {
                                        if (_model.choiceChipsValue == 'Gift') {
                                          await addpageUsersRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'gift_expense_total': FieldValue
                                                    .increment(double.parse(_model
                                                        .numberInputTextFieldTextController
                                                        .text)),
                                              },
                                            ),
                                          });
                                        } else {
                                          if (_model.choiceChipsValue ==
                                              'Health') {
                                            await addpageUsersRecord.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'health_expense_total':
                                                      FieldValue.increment(
                                                          double.parse(_model
                                                              .numberInputTextFieldTextController
                                                              .text)),
                                                },
                                              ),
                                            });
                                          } else {
                                            if (_model.choiceChipsValue ==
                                                'Clothes') {
                                              await addpageUsersRecord.reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'clothes_expense_total':
                                                        FieldValue.increment(
                                                            double.parse(_model
                                                                .numberInputTextFieldTextController
                                                                .text)),
                                                  },
                                                ),
                                              });
                                            } else {
                                              if (_model.choiceChipsValue ==
                                                  'Donation') {
                                                await addpageUsersRecord
                                                    .reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'donation_expense_total':
                                                          FieldValue.increment(
                                                              double.parse(_model
                                                                  .numberInputTextFieldTextController
                                                                  .text)),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (_model.choiceChipsValue ==
                                                    'Beauty') {
                                                  await addpageUsersRecord
                                                      .reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'beauty_expense_total':
                                                            FieldValue.increment(
                                                                double.parse(_model
                                                                    .numberInputTextFieldTextController
                                                                    .text)),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  if (_model.choiceChipsValue ==
                                                      'Home') {
                                                    await addpageUsersRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'home_expense_total':
                                                              FieldValue.increment(
                                                                  double.parse(_model
                                                                      .numberInputTextFieldTextController
                                                                      .text)),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'no category was selected',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                      ),
                                                    );
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }

                                    await TransactionsRecord.collection
                                        .doc()
                                        .set({
                                      ...createTransactionsRecordData(
                                        amount: int.tryParse(_model
                                            .numberInputTextFieldTextController
                                            .text),
                                        category: FFAppState().selectedCategory,
                                        uid: addpageUsersRecord.reference.id,
                                        account: FFAppState().selectedAccount,
                                        transactionType: 'Income',
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'timestamp':
                                              FieldValue.serverTimestamp(),
                                        },
                                      ),
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'New Visa Income Added!',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  } else {
                                    if (FFAppState().selectedAccount ==
                                        'Mastercard') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'mastercard_balance': FieldValue
                                                .increment(-(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text))),
                                            'mastercard_earning_total': FieldValue
                                                .increment(-(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text))),
                                          },
                                        ),
                                      });
                                      if (_model.choiceChipsValue == 'Car') {
                                        await addpageUsersRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'car_expense_total': FieldValue
                                                  .increment(double.parse(_model
                                                      .numberInputTextFieldTextController
                                                      .text)),
                                            },
                                          ),
                                        });
                                      } else {
                                        if (_model.choiceChipsValue == 'Food') {
                                          await addpageUsersRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'food_expense_total': FieldValue
                                                    .increment(double.parse(_model
                                                        .numberInputTextFieldTextController
                                                        .text)),
                                              },
                                            ),
                                          });
                                        } else {
                                          if (_model.choiceChipsValue ==
                                              'Gift') {
                                            await addpageUsersRecord.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'gift_expense_total':
                                                      FieldValue.increment(
                                                          double.parse(_model
                                                              .numberInputTextFieldTextController
                                                              .text)),
                                                },
                                              ),
                                            });
                                          } else {
                                            if (_model.choiceChipsValue ==
                                                'Health') {
                                              await addpageUsersRecord.reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'health_expense_total':
                                                        FieldValue.increment(
                                                            double.parse(_model
                                                                .numberInputTextFieldTextController
                                                                .text)),
                                                  },
                                                ),
                                              });
                                            } else {
                                              if (_model.choiceChipsValue ==
                                                  'Clothes') {
                                                await addpageUsersRecord
                                                    .reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'clothes_expense_total':
                                                          FieldValue.increment(
                                                              double.parse(_model
                                                                  .numberInputTextFieldTextController
                                                                  .text)),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (_model.choiceChipsValue ==
                                                    'Donation') {
                                                  await addpageUsersRecord
                                                      .reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'donation_expense_total':
                                                            FieldValue.increment(
                                                                double.parse(_model
                                                                    .numberInputTextFieldTextController
                                                                    .text)),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  if (_model.choiceChipsValue ==
                                                      'Beauty') {
                                                    await addpageUsersRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'beauty_expense_total':
                                                              FieldValue.increment(
                                                                  double.parse(_model
                                                                      .numberInputTextFieldTextController
                                                                      .text)),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if (_model
                                                            .choiceChipsValue ==
                                                        'Home') {
                                                      await addpageUsersRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'home_expense_total':
                                                                FieldValue.increment(
                                                                    double.parse(_model
                                                                        .numberInputTextFieldTextController
                                                                        .text)),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'Error Choice Chips',
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryText,
                                                            ),
                                                          ),
                                                          duration: Duration(
                                                              milliseconds:
                                                                  4000),
                                                          backgroundColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .secondary,
                                                        ),
                                                      );
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }

                                      await TransactionsRecord.collection
                                          .doc()
                                          .set({
                                        ...createTransactionsRecordData(
                                          amount: int.tryParse(_model
                                              .numberInputTextFieldTextController
                                              .text),
                                          category:
                                              FFAppState().selectedCategory,
                                          uid: addpageUsersRecord.reference.id,
                                          account: FFAppState().selectedAccount,
                                          transactionType: 'Income',
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'timestamp':
                                                FieldValue.serverTimestamp(),
                                          },
                                        ),
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'New Mastercard Income Added!',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Error no account was selected',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    }
                                  }
                                }
                              } else {
                                await addpageUsersRecord.reference
                                    .update(createUsersRecordData(
                                  carExpenseTotal:
                                      addpageUsersRecord.carExpenseTotal,
                                  foodExpenseTotal:
                                      addpageUsersRecord.foodExpenseTotal,
                                  giftExpenseTotal:
                                      addpageUsersRecord.giftExpenseTotal,
                                  healthExpenseTotal:
                                      addpageUsersRecord.healthExpenseTotal,
                                  clothesExpenseTotal:
                                      addpageUsersRecord.clothesExpenseTotal,
                                  donationExpenseTotal:
                                      addpageUsersRecord.donationExpenseTotal,
                                  beautyExpenseTotal:
                                      addpageUsersRecord.beautyExpenseTotal,
                                  homeExpenseTotal:
                                      addpageUsersRecord.homeExpenseTotal,
                                  expenseLastReset: getCurrentTimestamp,
                                ));
                                if (FFAppState().selectedAccount == 'Cash') {
                                  await addpageUsersRecord.reference.update({
                                    ...mapToFirestore(
                                      {
                                        'cash_balance': FieldValue.increment(
                                            -(double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text))),
                                        'cash_earning_total': FieldValue
                                            .increment(-(double.parse(_model
                                                .numberInputTextFieldTextController
                                                .text))),
                                      },
                                    ),
                                  });
                                  if (FFAppState().selectedCategory == 'Car') {
                                    await addpageUsersRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'car_expense_total': FieldValue
                                              .increment(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text)),
                                        },
                                      ),
                                    });
                                  } else {
                                    if (FFAppState().selectedCategory ==
                                        'Food') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'food_expense_total': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                          },
                                        ),
                                      });
                                    } else {
                                      if (FFAppState().selectedCategory ==
                                          'Gift') {
                                        await addpageUsersRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'gift_expense_total': FieldValue
                                                  .increment(double.parse(_model
                                                      .numberInputTextFieldTextController
                                                      .text)),
                                            },
                                          ),
                                        });
                                      } else {
                                        if (FFAppState().selectedCategory ==
                                            'Health') {
                                          await addpageUsersRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'health_expense_total':
                                                    FieldValue.increment(
                                                        double.parse(_model
                                                            .numberInputTextFieldTextController
                                                            .text)),
                                              },
                                            ),
                                          });
                                        } else {
                                          if (FFAppState().selectedCategory ==
                                              'Clothes') {
                                            await addpageUsersRecord.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'clothes_expense_total':
                                                      FieldValue.increment(
                                                          double.parse(_model
                                                              .numberInputTextFieldTextController
                                                              .text)),
                                                },
                                              ),
                                            });
                                          } else {
                                            if (FFAppState().selectedCategory ==
                                                'Donation') {
                                              await addpageUsersRecord.reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'donation_expense_total':
                                                        FieldValue.increment(
                                                            double.parse(_model
                                                                .numberInputTextFieldTextController
                                                                .text)),
                                                  },
                                                ),
                                              });
                                            } else {
                                              if (FFAppState()
                                                      .selectedCategory ==
                                                  'Beauty') {
                                                await addpageUsersRecord
                                                    .reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'beauty_expense_total':
                                                          FieldValue.increment(
                                                              double.parse(_model
                                                                  .numberInputTextFieldTextController
                                                                  .text)),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (FFAppState()
                                                        .selectedCategory ==
                                                    'Home') {
                                                  await addpageUsersRecord
                                                      .reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'home_expense_total':
                                                            FieldValue.increment(
                                                                double.parse(_model
                                                                    .numberInputTextFieldTextController
                                                                    .text)),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'no category was selected',
                                                        style: TextStyle(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                        ),
                                                      ),
                                                      duration: Duration(
                                                          milliseconds: 4000),
                                                      backgroundColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                    ),
                                                  );
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }

                                  await TransactionsRecord.collection
                                      .doc()
                                      .set({
                                    ...createTransactionsRecordData(
                                      amount: int.tryParse(_model
                                          .numberInputTextFieldTextController
                                          .text),
                                      category: FFAppState().selectedCategory,
                                      uid: addpageUsersRecord.reference.id,
                                      account: FFAppState().selectedAccount,
                                      transactionType: 'Expenses',
                                      label: _model.textController2.text,
                                      notes: _model.textController3.text,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'timestamp':
                                            FieldValue.serverTimestamp(),
                                      },
                                    ),
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'New Cash Expenses Added!',
                                        style: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .secondary,
                                    ),
                                  );
                                } else {
                                  if (FFAppState().selectedAccount == 'Visa') {
                                    await addpageUsersRecord.reference.update({
                                      ...mapToFirestore(
                                        {
                                          'visa_balance': FieldValue.increment(
                                              -(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text))),
                                          'visa_earning_total': FieldValue
                                              .increment(-(double.parse(_model
                                                  .numberInputTextFieldTextController
                                                  .text))),
                                        },
                                      ),
                                    });
                                    if (FFAppState().selectedCategory ==
                                        'Car') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'car_expense_total': FieldValue
                                                .increment(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text)),
                                          },
                                        ),
                                      });
                                    } else {
                                      if (FFAppState().selectedCategory ==
                                          'Food') {
                                        await addpageUsersRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'food_expense_total': FieldValue
                                                  .increment(double.parse(_model
                                                      .numberInputTextFieldTextController
                                                      .text)),
                                            },
                                          ),
                                        });
                                      } else {
                                        if (FFAppState().selectedCategory ==
                                            'Gift') {
                                          await addpageUsersRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'gift_expense_total': FieldValue
                                                    .increment(double.parse(_model
                                                        .numberInputTextFieldTextController
                                                        .text)),
                                              },
                                            ),
                                          });
                                        } else {
                                          if (FFAppState().selectedCategory ==
                                              'Health') {
                                            await addpageUsersRecord.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'health_expense_total':
                                                      FieldValue.increment(
                                                          double.parse(_model
                                                              .numberInputTextFieldTextController
                                                              .text)),
                                                },
                                              ),
                                            });
                                          } else {
                                            if (FFAppState().selectedCategory ==
                                                'Clothes') {
                                              await addpageUsersRecord.reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'clothes_expense_total':
                                                        FieldValue.increment(
                                                            double.parse(_model
                                                                .numberInputTextFieldTextController
                                                                .text)),
                                                  },
                                                ),
                                              });
                                            } else {
                                              if (FFAppState()
                                                      .selectedCategory ==
                                                  'Donation') {
                                                await addpageUsersRecord
                                                    .reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'donation_expense_total':
                                                          FieldValue.increment(
                                                              double.parse(_model
                                                                  .numberInputTextFieldTextController
                                                                  .text)),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (FFAppState()
                                                        .selectedCategory ==
                                                    'Beauty') {
                                                  await addpageUsersRecord
                                                      .reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'beauty_expense_total':
                                                            FieldValue.increment(
                                                                double.parse(_model
                                                                    .numberInputTextFieldTextController
                                                                    .text)),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  if (FFAppState()
                                                          .selectedCategory ==
                                                      'Home') {
                                                    await addpageUsersRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'home_expense_total':
                                                              FieldValue.increment(
                                                                  double.parse(_model
                                                                      .numberInputTextFieldTextController
                                                                      .text)),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'no category was selected',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                      ),
                                                    );
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }

                                    await TransactionsRecord.collection
                                        .doc()
                                        .set({
                                      ...createTransactionsRecordData(
                                        amount: int.tryParse(_model
                                            .numberInputTextFieldTextController
                                            .text),
                                        category: FFAppState().selectedCategory,
                                        uid: addpageUsersRecord.reference.id,
                                        account: FFAppState().selectedAccount,
                                        transactionType: 'Expenses',
                                        label: _model.textController2.text,
                                        notes: _model.textController3.text,
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'timestamp':
                                              FieldValue.serverTimestamp(),
                                        },
                                      ),
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'New Visa Expenses Added!',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .secondary,
                                      ),
                                    );
                                  } else {
                                    if (FFAppState().selectedAccount ==
                                        'Mastercard') {
                                      await addpageUsersRecord.reference
                                          .update({
                                        ...mapToFirestore(
                                          {
                                            'mastercard_balance': FieldValue
                                                .increment(-(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text))),
                                            'mastercard_earning_total': FieldValue
                                                .increment(-(double.parse(_model
                                                    .numberInputTextFieldTextController
                                                    .text))),
                                          },
                                        ),
                                      });
                                      if (FFAppState().selectedCategory ==
                                          'Car') {
                                        await addpageUsersRecord.reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'car_expense_total': FieldValue
                                                  .increment(double.parse(_model
                                                      .numberInputTextFieldTextController
                                                      .text)),
                                            },
                                          ),
                                        });
                                      } else {
                                        if (FFAppState().selectedCategory ==
                                            'Food') {
                                          await addpageUsersRecord.reference
                                              .update({
                                            ...mapToFirestore(
                                              {
                                                'food_expense_total': FieldValue
                                                    .increment(double.parse(_model
                                                        .numberInputTextFieldTextController
                                                        .text)),
                                              },
                                            ),
                                          });
                                        } else {
                                          if (FFAppState().selectedCategory ==
                                              'Gift') {
                                            await addpageUsersRecord.reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'gift_expense_total':
                                                      FieldValue.increment(
                                                          double.parse(_model
                                                              .numberInputTextFieldTextController
                                                              .text)),
                                                },
                                              ),
                                            });
                                          } else {
                                            if (FFAppState().selectedCategory ==
                                                'Health') {
                                              await addpageUsersRecord.reference
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'health_expense_total':
                                                        FieldValue.increment(
                                                            double.parse(_model
                                                                .numberInputTextFieldTextController
                                                                .text)),
                                                  },
                                                ),
                                              });
                                            } else {
                                              if (FFAppState()
                                                      .selectedCategory ==
                                                  'Clothes') {
                                                await addpageUsersRecord
                                                    .reference
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'clothes_expense_total':
                                                          FieldValue.increment(
                                                              double.parse(_model
                                                                  .numberInputTextFieldTextController
                                                                  .text)),
                                                    },
                                                  ),
                                                });
                                              } else {
                                                if (FFAppState()
                                                        .selectedCategory ==
                                                    'Donation') {
                                                  await addpageUsersRecord
                                                      .reference
                                                      .update({
                                                    ...mapToFirestore(
                                                      {
                                                        'donation_expense_total':
                                                            FieldValue.increment(
                                                                double.parse(_model
                                                                    .numberInputTextFieldTextController
                                                                    .text)),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  if (FFAppState()
                                                          .selectedCategory ==
                                                      'Beauty') {
                                                    await addpageUsersRecord
                                                        .reference
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'beauty_expense_total':
                                                              FieldValue.increment(
                                                                  double.parse(_model
                                                                      .numberInputTextFieldTextController
                                                                      .text)),
                                                        },
                                                      ),
                                                    });
                                                  } else {
                                                    if (FFAppState()
                                                            .selectedCategory ==
                                                        'Home') {
                                                      await addpageUsersRecord
                                                          .reference
                                                          .update({
                                                        ...mapToFirestore(
                                                          {
                                                            'home_expense_total':
                                                                FieldValue.increment(
                                                                    double.parse(_model
                                                                        .numberInputTextFieldTextController
                                                                        .text)),
                                                          },
                                                        ),
                                                      });
                                                    } else {
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'no category was selected',
                                                            style: TextStyle(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryText,
                                                            ),
                                                          ),
                                                          duration: Duration(
                                                              milliseconds:
                                                                  4000),
                                                          backgroundColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .secondary,
                                                        ),
                                                      );
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }

                                      await TransactionsRecord.collection
                                          .doc()
                                          .set({
                                        ...createTransactionsRecordData(
                                          amount: int.tryParse(_model
                                              .numberInputTextFieldTextController
                                              .text),
                                          category:
                                              FFAppState().selectedCategory,
                                          uid: addpageUsersRecord.reference.id,
                                          account: FFAppState().selectedAccount,
                                          transactionType: 'Expenses',
                                          label: _model.textController2.text,
                                          notes: _model.textController3.text,
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'timestamp':
                                                FieldValue.serverTimestamp(),
                                          },
                                        ),
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'New Mastercard Expenses Added!',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Error no account was selected',
                                            style: TextStyle(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      );
                                    }
                                  }
                                }
                              }
                            }

                            context.pushNamed(HomepageWidget.routeName);
                          },
                          text: 'Confirm',
                          options: FFButtonOptions(
                            width: MediaQuery.sizeOf(context).width * 0.9,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFF1CA380),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.roboto(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
