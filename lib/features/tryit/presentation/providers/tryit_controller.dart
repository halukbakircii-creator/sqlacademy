import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/tryit/domain/entities/query_result.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';
import 'package:sqlacademy/features/tryit/presentation/providers/tryit_providers.dart';

enum TryItStatus { idle, running, success, failure }

class TryItState {
  const TryItState({
    this.status = TryItStatus.idle,
    this.result,
    this.errorMessage,
  });

  final TryItStatus status;
  final QueryResult? result;
  final String? errorMessage;
}

class TryItController extends Notifier<TryItState> {
  @override
  TryItState build() => const TryItState();

  Future<void> run(String sql) async {
    state = const TryItState(status: TryItStatus.running);
    try {
      final result = await ref.read(runQueryProvider).call(sql);
      if (!ref.mounted) return;
      state = TryItState(status: TryItStatus.success, result: result);
    } on SqlSandboxException catch (error) {
      if (!ref.mounted) return;
      state = TryItState(
        status: TryItStatus.failure,
        errorMessage: error.message,
      );
    }
  }

  Future<void> reset() async {
    await ref.read(resetSandboxProvider).call();
    if (!ref.mounted) return;
    state = const TryItState(
      status: TryItStatus.success,
      result: QueryResult(message: 'Veritabanı başlangıç haline döndürüldü.'),
    );
  }
}

final tryItControllerProvider =
    NotifierProvider.autoDispose<TryItController, TryItState>(
  TryItController.new,
);
