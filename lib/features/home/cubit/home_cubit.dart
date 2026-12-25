import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti7/features/home/cubit/states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeIntialStates());
}
