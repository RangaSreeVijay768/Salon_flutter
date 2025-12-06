class Analytics {
  String? message;
  Filters? filters;
  Kpis? kpis;
  List<RevenueTrend>? revenueTrend;
  List<PaymentBreakdown>? paymentBreakdown;
  List<TopServices>? topServices;
  List<EmployeePerformance>? employeePerformance;
  List<UserPerformance>? userPerformance;
  CustomerStats? customerStats;
  List<TopCustomers>? topCustomers;

  Analytics(
      {this.message,
        this.filters,
        this.kpis,
        this.revenueTrend,
        this.paymentBreakdown,
        this.topServices,
        this.employeePerformance,
        this.userPerformance,
        this.customerStats,
        this.topCustomers});

  Analytics.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    filters =
    json['filters'] != null ? new Filters.fromJson(json['filters']) : null;
    kpis = json['kpis'] != null ? new Kpis.fromJson(json['kpis']) : null;
    if (json['revenueTrend'] != null) {
      revenueTrend = <RevenueTrend>[];
      json['revenueTrend'].forEach((v) {
        revenueTrend!.add(new RevenueTrend.fromJson(v));
      });
    }
    if (json['paymentBreakdown'] != null) {
      paymentBreakdown = <PaymentBreakdown>[];
      json['paymentBreakdown'].forEach((v) {
        paymentBreakdown!.add(new PaymentBreakdown.fromJson(v));
      });
    }
    if (json['topServices'] != null) {
      topServices = <TopServices>[];
      json['topServices'].forEach((v) {
        topServices!.add(new TopServices.fromJson(v));
      });
    }
    if (json['employeePerformance'] != null) {
      employeePerformance = <EmployeePerformance>[];
      json['employeePerformance'].forEach((v) {
        employeePerformance!.add(new EmployeePerformance.fromJson(v));
      });
    }
    if (json['userPerformance'] != null) {
      userPerformance = <UserPerformance>[];
      json['userPerformance'].forEach((v) {
        userPerformance!.add(new UserPerformance.fromJson(v));
      });
    }
    customerStats = json['customerStats'] != null
        ? new CustomerStats.fromJson(json['customerStats'])
        : null;
    if (json['topCustomers'] != null) {
      topCustomers = <TopCustomers>[];
      json['topCustomers'].forEach((v) {
        topCustomers!.add(new TopCustomers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.filters != null) {
      data['filters'] = this.filters!.toJson();
    }
    if (this.kpis != null) {
      data['kpis'] = this.kpis!.toJson();
    }
    if (this.revenueTrend != null) {
      data['revenueTrend'] = this.revenueTrend!.map((v) => v.toJson()).toList();
    }
    if (this.paymentBreakdown != null) {
      data['paymentBreakdown'] =
          this.paymentBreakdown!.map((v) => v.toJson()).toList();
    }
    if (this.topServices != null) {
      data['topServices'] = this.topServices!.map((v) => v.toJson()).toList();
    }
    if (this.employeePerformance != null) {
      data['employeePerformance'] =
          this.employeePerformance!.map((v) => v.toJson()).toList();
    }
    if (this.userPerformance != null) {
      data['userPerformance'] =
          this.userPerformance!.map((v) => v.toJson()).toList();
    }
    if (this.customerStats != null) {
      data['customerStats'] = this.customerStats!.toJson();
    }
    if (this.topCustomers != null) {
      data['topCustomers'] = this.topCustomers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Filters {
  String? startDate;
  String? endDate;

  Filters({this.startDate, this.endDate});

  Filters.fromJson(Map<String, dynamic> json) {
    startDate = json['startDate'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    return data;
  }
}

class Kpis {
  int? revenue;
  int? bookings;
  String? topEmployee;
  String? topService;
  String? topUser;

  Kpis(
      {this.revenue,
        this.bookings,
        this.topEmployee,
        this.topService,
        this.topUser});

  Kpis.fromJson(Map<String, dynamic> json) {
    revenue = json['revenue'];
    bookings = json['bookings'];
    topEmployee = json['topEmployee'];
    topService = json['topService'];
    topUser = json['topUser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['revenue'] = this.revenue;
    data['bookings'] = this.bookings;
    data['topEmployee'] = this.topEmployee;
    data['topService'] = this.topService;
    data['topUser'] = this.topUser;
    return data;
  }
}

class RevenueTrend {
  int? total;
  String? date;

  RevenueTrend({this.total, this.date});

  RevenueTrend.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['date'] = this.date;
    return data;
  }
}

class PaymentBreakdown {
  int? total;
  String? type;

  PaymentBreakdown({this.total, this.type});

  PaymentBreakdown.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['type'] = this.type;
    return data;
  }
}

class TopServices {
  int? bookings;
  String? name;

  TopServices({this.bookings, this.name});

  TopServices.fromJson(Map<String, dynamic> json) {
    bookings = json['bookings'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bookings'] = this.bookings;
    data['name'] = this.name;
    return data;
  }
}

class EmployeePerformance {
  int? bookings;
  int? revenue;
  String? name;

  EmployeePerformance({this.bookings, this.revenue, this.name});

  EmployeePerformance.fromJson(Map<String, dynamic> json) {
    bookings = json['bookings'];
    revenue = json['revenue'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bookings'] = this.bookings;
    data['revenue'] = this.revenue;
    data['name'] = this.name;
    return data;
  }
}

class CustomerStats {
  int? newCustomers;
  int? returningCustomers;

  CustomerStats({this.newCustomers, this.returningCustomers});

  CustomerStats.fromJson(Map<String, dynamic> json) {
    newCustomers = json['newCustomers'];
    returningCustomers = json['returningCustomers'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['newCustomers'] = this.newCustomers;
    data['returningCustomers'] = this.returningCustomers;
    return data;
  }
}

class TopCustomers {
  String? contact;
  int? totalSpent;
  String? name;

  TopCustomers({this.contact, this.totalSpent, this.name});

  TopCustomers.fromJson(Map<String, dynamic> json) {
    contact = json['contact'];
    totalSpent = json['totalSpent'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contact'] = this.contact;
    data['totalSpent'] = this.totalSpent;
    data['name'] = this.name;
    return data;
  }
}



class UserPerformance {
  int? bookings;
  String? name;

  UserPerformance({this.bookings, this.name});

  UserPerformance.fromJson(Map<String, dynamic> json) {
    bookings = json['bookings'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bookings'] = this.bookings;
    data['name'] = this.name;
    return data;
  }
}
