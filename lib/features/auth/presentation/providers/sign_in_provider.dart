import 'package:flowchat/features/auth/presentation/viewmodel/authentication/sign_in/sign_in_state.dart';
import 'package:flowchat/features/auth/presentation/viewmodel/authentication/sign_in/sign_in_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final signinProvider = NotifierProvider<SignInViewModel,SignInState>(SignInViewModel.new);