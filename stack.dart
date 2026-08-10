class Stack<T> {
  int size;
  int top = -1;
  
  late List<T?> array;

  Stack(this.size) {
    array = List<T?>.filled(size, null, growable: false);
  }

  void push(T x) {
    assert(!isFull(), 'Stack is full');
    array[++top] = x;
  }

  T pop() {
    assert(!isEmpty(), 'Stack is empty');
    T value = array[top] as T; 
    array[top--] = null; 
    return value;
  }

  T peek() {
    assert(!isEmpty(), 'Stack is empty');
    return array[top] as T;
  }

  bool isFull() {
    return top == size - 1;
  }

  bool isEmpty() {
    return top == -1;
  }
}

String reverseSubwords(String line) {
  if (line.isEmpty) {
    return line;
  }

  String result = "";
  
  Stack<String> stack = Stack<String>(line.length);

  for (int i = 0; i < line.length; i++) {
    if (line[i] != ' ') {
      stack.push(line[i]);
    } else {
      while (!stack.isEmpty()) {
        result += stack.peek();
        stack.pop();
      }
      result += ' ';
    }
  }

  while (!stack.isEmpty()) {
    result += stack.peek();
    stack.pop();
  }

  return result;
}
 int reverse_num(int num)
 {
    if(num==0)
    {
        return 0;
    }
    else
    {
        Stack<int> stack = Stack<int>(10);
        while(num>0)
        {
            stack.push(num%10);
            num=num~/10;
        }
        int multiplier = 1;
        int res=0;
        while(!stack.isEmpty())
        {
            res += stack.pop()*multiplier;
            multiplier*=10;
        }

        return res;
    }

 }
 String removeDuplicates(String S)

 
 {
    String result = "";
      Stack<String> stack = Stack<String>(S.length);

    for(int i=0;i<S.length;i++)
    {
        if(stack.isEmpty() || stack.peek()!=S[i])
        {
            stack.push(S[i]);
        }
        else
        {
            stack.pop();
        }
       
    }
    while(!stack.isEmpty())
    {
        result = stack.pop() + result;
    }

   return result;
}


void main() {
    //   String input = "abc d efg xy";

    //   print("Original: \$input");
    //   String reversed = reverseSubwords(input);
    //   print("Reversed: ${reversed}"); 
    //   int number = 1234;
    //     print("Original number: \$number");
    //     int reversedNumber = reverse_num(number);
    //     print("Reversed number: ${reversedNumber}");
    String input = "abbaca";
    print("Original: ${input}");
    String result = removeDuplicates(input);
    print("Result after removing duplicates: ${result}");




  
  
}