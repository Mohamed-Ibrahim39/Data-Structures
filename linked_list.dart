import 'dart:math';

class Node {
  int data;
  Node? next;
  

  Node(this.data);
}
class LinkedList {
  Node? head;
  Node? tail;
  int size = 0;

  void insert_front(int data) {
    Node newNode = Node(data);
    if (head == null) {
      head = newNode;
      tail = newNode;
    } else {
      newNode.next = head;
      head = newNode;
    }
    ++size;
  }
  void insert_back(int data) {
    Node newNode = Node(data);

    if (head == null) {
      head = newNode;
      tail = newNode;
    } 
    else {
      tail!.next = newNode;
      
      tail = newNode;
    }
    
    size++;
  }
  void delete_front() {
    if (head == null) {
      print("List is empty");
      return;
    }
    head = head!.next;
    if (head == null) {
      tail = null;
    }
    size--;
  }
  int insert_nth_front(int n)
  {
    int ctr =0;
    for(Node? current = head; current != null; current = current.next)
    {
      if (++ctr == n)
				return current.data;
    }
    print("Index out of bounds");
    return -1;



  }
  int insert_nth_back(int n)
  {
   if(size < n)
   {
     print("Index out of bounds");
     return -1;
   }
   else 
   {
      return insert_nth_front(size - n +1);
   }
  }
  bool isSame(LinkedList other) {
  if (this.size != other.size) {
    return false; 
  }

  Node? curr1 = this.head;
  Node? curr2 = other.head;

  while (curr1 != null && curr2 != null) {
    
    if (curr1.data != curr2.data) {
      return false; 
    }

    curr1 = curr1.next;
    curr2 = curr2.next;
  }

  return true;
}
bool isSameWithoutSize(LinkedList other) {
  Node? curr1 = this.head;
  Node? curr2 = other.head;
  while (curr1 != null && curr2 != null) {
    if (curr1.data != curr2.data) {
      return false; 
    }
    curr1 = curr1.next;
    curr2 = curr2.next;
  }
  return curr1 == null && curr2 == null; 
}
void swapHeadAndTail() {
  if (head == null || head == tail) {
    return;
  }
  if(head!.next == tail)
  {
    head!.next = null;
    tail!.next = head;
    Node? temp = head;
    head = tail;
    tail = temp;
  }
  else
  {
    Node? temp = head;
    Node? prev=head;
    while(prev!.next != tail)
    {
      prev = prev.next;
    }
   head=tail;
   tail= temp;
  head!.next = temp?.next;
   tail!.next = null;
   prev.next = tail;



  }
}
void left_rotate(int k)
{
  if (head == null || head == tail) {
    return;
  }
   int x = k % size;
 

  for (int i = 0; i < x; i++) {
    tail!.next = head;
    tail = head;
    head = head!.next;
    tail!.next = null;
  

  }
}
void remove_duplicates() {
  if (head == null) return;

  for (Node? current = head; current != null; current = current.next) {
    Node? prev = current;
    Node? temp = current.next;

    while (temp != null) {
      if (current.data == temp.data) {
        prev!.next = temp.next;
        
        if (temp == tail) {
          tail = prev;
        }
        
        size--;
        temp = prev.next;
      } else {
        prev = temp;
        temp = temp.next;
      }
    }
  }
}
void remove_last_occurance(int key) {
Node? current = head;
Node? prevcurrent = null;
Node? temp = null;
Node? prev = null;
while (current != null) {
  if (current.data == key) {
    temp = current;
    prev = prevcurrent;
  }
  prevcurrent = current;
  current = current.next;
}
if(temp==head)
{
  head = head!.next;
  if (head == null) { 
    tail = null;
  }
  size--;
}
else if(temp==tail)
{
  prev!.next = null;
  tail = prev;
  size--;
 
}
else if(temp!=null)
{
  prev!.next = temp.next;
  size--;
}

}
void move_to_back(int key) {
  if (head == null || head == tail) return;

  Node? current = head;
  Node? prevcurrent = null;
  Node? temp = null;
  Node? prevtail = tail; 

  while (current != prevtail?.next) {
    if (current?.data == key) {
      temp = current;
      current = current?.next; 

      if (temp == prevtail) {
        break;
      } else if (temp == head) {
        tail!.next = temp;
        head = head!.next;
        tail = temp;
        tail!.next = null;
      } else {
        prevcurrent!.next = temp!.next;
        tail!.next = temp;
        tail = temp;
        tail!.next = null;
      }
    } else {
      prevcurrent = current;
      current = current?.next;
    }
  }
}
int max_fun({Node? head,bool is_frist_call = true}) {
  if (is_frist_call) {
    return max_fun(head: this.head, is_frist_call: false);
  }
  if (head == null)
			return -999;	
  return  max(head.data,max_fun(head: head.next,is_frist_call: false));  
}


 

  void display() {
   
    Node? current = head;
    while (current != null) {
      print(current.data);
      current = current.next;
    }
    // print ("Size: $size");
  }
}
main() {
  LinkedList list = LinkedList();
  list.insert_back(1);
  list.insert_back(2);
  list.insert_back(1);
  list.insert_back(3);
  list.insert_back(2);
  list.insert_back(4);
  list.insert_back(3);
  list.insert_back(5);
  list.insert_back(2);



  print(list.max_fun());
  // list.display();

}