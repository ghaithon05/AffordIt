class Budget {
  double income;
  double bills;
  double monthlySavings;

  Budget({this.income = 0, this.bills = 0, this.monthlySavings = 0});

  bool get isSet => income > 0;

  double getDailyAllowance(){
    double left = income-bills-monthlySavings;
    if(left<0){
      return 0;
    }
    else {return left/30;}
  }
  double getWeeklyAllowance(){
    return getDailyAllowance()*7;
  }
  String getVerdict(double price){
    if(price <= getDailyAllowance()){
      return 'Yes you can purchase';
    }
    if(price <= getWeeklyAllowance()){
      return 'Consider Carefully before purchasing';
    }
    return 'no don\'t purchase';
  }
  @override
  String toString() {
    return 'Income: $income Bills: $bills Savings: $monthlySavings';
  }
}