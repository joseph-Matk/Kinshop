import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'adress_set_o_k_widget.dart' show AdressSetOKWidget;
import 'package:flutter/material.dart';

class AdressSetOKModel extends FlutterFlowModel<AdressSetOKWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Name_place widget.
  FocusNode? namePlaceFocusNode;
  TextEditingController? namePlaceTextController;
  String? Function(BuildContext, String?)? namePlaceTextControllerValidator;
  // State field(s) for name_street widget.
  FocusNode? nameStreetFocusNode;
  TextEditingController? nameStreetTextController;
  String? Function(BuildContext, String?)? nameStreetTextControllerValidator;
  // State field(s) for quartier widget.
  FocusNode? quartierFocusNode;
  TextEditingController? quartierTextController;
  String? Function(BuildContext, String?)? quartierTextControllerValidator;
  // State field(s) for refference widget.
  FocusNode? refferenceFocusNode;
  TextEditingController? refferenceTextController;
  String? Function(BuildContext, String?)? refferenceTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for number_part widget.
  FocusNode? numberPartFocusNode;
  TextEditingController? numberPartTextController;
  String? Function(BuildContext, String?)? numberPartTextControllerValidator;
  // State field(s) for number_phone widget.
  FocusNode? numberPhoneFocusNode;
  TextEditingController? numberPhoneTextController;
  String? Function(BuildContext, String?)? numberPhoneTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  AdressesRecord? docu;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    namePlaceFocusNode?.dispose();
    namePlaceTextController?.dispose();

    nameStreetFocusNode?.dispose();
    nameStreetTextController?.dispose();

    quartierFocusNode?.dispose();
    quartierTextController?.dispose();

    refferenceFocusNode?.dispose();
    refferenceTextController?.dispose();

    numberPartFocusNode?.dispose();
    numberPartTextController?.dispose();

    numberPhoneFocusNode?.dispose();
    numberPhoneTextController?.dispose();
  }
}
