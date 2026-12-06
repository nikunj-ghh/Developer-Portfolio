echo "================================"
echo "       SIMPLE CALCULATOR"
echo "================================"
echo "Enter first number:"
read num1
echo "Enter second number:"
read num2
echo "Select Operation:"
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
read choice
case $choice in
1)
result=$((num1 + num2))
 echo "Addition = $result"
 ;;
2)
result=$((num1 - num2))
 echo "Subtraction = $result"
 ;;
3)
 result=$((num1 * num2))
  echo "Multiplication = $result"
 ;;
4)
 if [ "$num2" -eq 0 ]; then
 echo "Error: Division by zero is not allowed."
  else
result=$((num1 / num2))
echo "Division = $result"
fi
;;
*)
  echo "Invalid choice!"
   ;;
esac
echo "================================"
echo "       CALCULATION COMPLETED"
echo "================================"
