import 'package:elcenter/core/services/mail_service.dart';
import 'package:elcenter/features/authentication/presentation/cubit/verification_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerificationCubit extends Cubit<VerificationState> {
  VerificationCubit() : super(const VerificationInitial());

  Future<void> openMail() async {
    if (state is VerificationOpening) return; // ignore double taps
    emit(const VerificationOpening());
    final opened = await MailService.openGmail();
    if (isClosed) return; // screen was left while waiting
    emit(opened ? const VerificationMailOpened() : const VerificationMailFailed());
  }
}
