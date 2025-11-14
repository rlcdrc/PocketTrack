import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'addpage_widget.dart' show AddpageWidget;
import 'package:flutter/material.dart';

class AddpageModel extends FlutterFlowModel<AddpageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for numberInputTextField widget.
  FocusNode? numberInputTextFieldFocusNode;
  TextEditingController? numberInputTextFieldTextController;
  String? Function(BuildContext, String?)?
      numberInputTextFieldTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    numberInputTextFieldFocusNode?.dispose();
    numberInputTextFieldTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController2?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();
  }
}
