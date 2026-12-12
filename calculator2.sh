    
 10     echo $(($1 - $2))
 11 }        
 12          
 13 multiply() {
 14     # TODO: Implement the function to multiply two numbers
 15     echo $(($1 * $2))
 16 }        
 17          
 18 divide() {
 19     # TODO: Implement the function to divide the first number by the second
 20     # Remember to handle division by zero
 21     if [[ $2 -ne 0 ]]; then
 22         echo $(($1 / $2))
 23     else 
 24         echo "Division by zero is not allowed."
 25     fi   
 26 }        
 27          
 28 echo "Enter first number: "
 29 read num1
 30 echo "Enter second number: "
 31 read num2
 32 echo "Enter operation (+, -, *, /): "
 33 read op  
 34          
 35 case $op in
 36     "+") result=$(add $num1 $num2);;
 37     "-") result=$(subtract $num1 $num2);;
 38     "*") result=$(multiply $num1 $num2);;
 39     "/") result=$(divide $num1 $num2);;
 40     *) result="Error: Invalid operation";;
 41 esac     
 42          
 43 echo "Result: $result"          
