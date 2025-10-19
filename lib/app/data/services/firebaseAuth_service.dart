import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import 'package:todo_project/app/data/services/api_service.dart';
import 'package:todo_project/app/data/services/dio_interceptors.dart';

class FirebaseAuthService {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  Logger logger = Logger();
  ApiService apiService = ApiService(
      dioInterceptors: DioInterceptors(connectivity: Connectivity()));

  Future<Either<String, User>> signIn(String email, String password) async {
    try {
      final UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      if (userCredential.user != null) {
        logger.i("Firebase sign in successful: ${userCredential.user!.uid}");
        return Right(userCredential.user!);
      }
      return Left("User is null");
    } on FirebaseAuthException catch (e) {
      logger.e("Sign in failed", error: e);
      return Left(e.message ?? "Sign in failed");
    } catch (e) {
      logger.e("Unexpected error", error: e);
      return Left("An unexpected error occurred");
    }
  }

  Future<Either<String, User>> signUp(String email, String password) async {
    try {
      final UserCredential userCredential = await firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      if (userCredential.user != null) {
        logger.i("Firebase sign up successful: ${userCredential.user!.uid}");
        return Right(userCredential.user!);
      }
      return Left("User is null");
    } on FirebaseAuthException catch (e) {
      logger.e("Sign up failed", error: e);
      return Left(e.message ?? "Sign up failed");
    } catch (e) {
      logger.e("Unexpected error", error: e);
      return Left("An unexpected error occurred");
    }
  }
}
