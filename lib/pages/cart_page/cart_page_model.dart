import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/cart_list_tile_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'cart_page_widget.dart' show CartPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CartPageModel extends FlutterFlowModel<CartPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in ListView widget.
  List<CartItemRecord>? action33;
  // Models for CartListTile dynamic component.
  late FlutterFlowDynamicModels<CartListTileModel> cartListTileModels;

  @override
  void initState(BuildContext context) {
    cartListTileModels = FlutterFlowDynamicModels(() => CartListTileModel());
  }

  @override
  void dispose() {
    cartListTileModels.dispose();
  }
}
