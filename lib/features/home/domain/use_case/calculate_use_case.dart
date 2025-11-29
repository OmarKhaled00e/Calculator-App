class CalculateUseCase {
  double? execute(double firstOperand, double secondOperand, String operator) {
    switch (operator) {
      case '+': return firstOperand + secondOperand;
      case '-': return firstOperand - secondOperand;
      case '×': return firstOperand * secondOperand;
      case '÷': return secondOperand != 0 ? firstOperand / secondOperand : 0;
      default: return null;
    }
  }
}
