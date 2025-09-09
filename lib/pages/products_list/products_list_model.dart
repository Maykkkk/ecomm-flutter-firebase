import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/product_list_tile_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'products_list_widget.dart' show ProductsListWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProductsListModel extends FlutterFlowModel<ProductsListWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for ProductListTile dynamic component.
  late FlutterFlowDynamicModels<ProductListTileModel> productListTileModels;
  // Stores action output result for [Firestore Query - Query a collection] action in ProductListTile widget.
  List<CartItemRecord>? action11;

  @override
  void initState(BuildContext context) {
    productListTileModels =
        FlutterFlowDynamicModels(() => ProductListTileModel());
  }

  @override
  void dispose() {
    productListTileModels.dispose();
  }
}
