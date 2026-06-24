// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:basic/app/core/network/dio_client.dart' as _i51;
import 'package:basic/app/project/repos/customers_repo.dart' as _i354;
import 'package:basic/app/project/repos/employees_repo.dart' as _i779;
import 'package:basic/app/project/repos/products_repo.dart' as _i631;
import 'package:basic/app/project/repos/records_repo.dart' as _i982;
import 'package:basic/app/project/repos/services_repo.dart' as _i101;
import 'package:basic/app/project/repos/users_repo.dart' as _i512;
import 'package:basic/app/project/services/customers_service.dart' as _i645;
import 'package:basic/app/project/services/employees_service.dart' as _i52;
import 'package:basic/app/project/services/products_service.dart' as _i124;
import 'package:basic/app/project/services/records_service.dart' as _i441;
import 'package:basic/app/project/services/services_service.dart' as _i365;
import 'package:basic/app/project/services/users_service.dart' as _i241;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i51.ADioClient>(() => _i51.ADioClient());
    gh.singleton<_i779.EmployeesRepo>(() => _i779.EmployeesRepo());
    gh.singleton<_i631.ProductsRepo>(() => _i631.ProductsRepo());
    gh.singleton<_i101.ServicesRepo>(() => _i101.ServicesRepo());
    gh.singleton<_i982.RecordsRepo>(() => _i982.RecordsRepo());
    gh.singleton<_i512.UsersRepo>(() => _i512.UsersRepo());
    gh.singleton<_i354.CustomersRepo>(() => _i354.CustomersRepo());
    gh.singleton<_i441.RecordsService>(() => _i441.RecordsService());
    gh.singleton<_i241.UsersService>(() => _i241.UsersService());
    gh.singleton<_i365.ServicesService>(() => _i365.ServicesService());
    gh.singleton<_i645.CustomersService>(() => _i645.CustomersService());
    gh.singleton<_i52.EmployeesService>(() => _i52.EmployeesService());
    gh.singleton<_i124.ProductsService>(() => _i124.ProductsService());
    return this;
  }
}
