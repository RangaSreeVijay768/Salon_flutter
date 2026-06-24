import 'package:basic/app/project/widgets/project_get_all_products/project_get_all_products_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '/app/core/blocs/base_cubit.dart';
import 'package:get_it/get_it.dart';
import '/app/core/database/boolean_status.dart';

part 'project_products_screen_state.dart';

part 'project_products_screen_cubit.freezed.dart';

class ProjectProductsScreenCubit extends BaseCubit<ProjectProductsScreenState> {
  ProjectProductsScreenCubit({required super.context})
      : super(initialState: ProjectProductsScreenState.initial());
}