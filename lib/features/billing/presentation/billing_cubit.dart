import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/billing/domain/billing_gateway.dart';
import 'package:legalhub/features/billing/domain/invoice.dart';
import 'billing_state.dart';

/// Owns the matter-invoices list surface (billing slice, D-BI5).
///
/// [load] fetches the invoice-metadata list on section open (the section
/// wires it after first frame, matching the roster/discovery/matters
/// pattern). Metadata only — nothing but the D-BI1 surface ever crosses the
/// [BillingGateway] boundary (D-11: no payment capability). Widgets render
/// [BillingState] and dispatch intents; they never call the gateway
/// directly.
class BillingCubit extends Cubit<BillingState>
    with ListLoadMixin<Invoice, BillingState> {
  BillingCubit(this._gateway) : super(const BillingState());

  final BillingGateway _gateway;

  @override
  ViewState<List<Invoice>> viewOf(BillingState state) => state.invoices;

  @override
  BillingState withView(BillingState state, ViewState<List<Invoice>> view) =>
      state.copyWith(invoices: view);

  /// Loads the invoice-metadata list. The initial state is already loading,
  /// so the first open never re-emits a redundant loading frame; a retry
  /// after an error re-enters loading. An empty list maps to [ViewEmpty]; a
  /// failure to [ViewError].
  Future<void> load() =>
      loadList(fetch: _gateway.fetchInvoices, dedupeInFlight: true);
}
