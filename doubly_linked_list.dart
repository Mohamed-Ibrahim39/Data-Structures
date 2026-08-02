class Node {
  int data;
  Node? next;
  Node? prev;

  Node(this.data);
}
class DoubleLinkedList {
  Node? head;
  Node? tail;
  int size = 0;

void link(Node? first, Node?second) {
		if(first!=null)
			first.next = second;
		if(second!=null)
			second.prev = first;
	}
  void embed_after(Node? node_before, int value) {
		// Add a node with value between node and its next
		Node? middle= new Node(value);
		++size;

		Node? node_after = node_before?.next;
		link(node_before, middle);
		link(middle, node_after);
	}
  void display() {
   
    Node? current = head;
    while (current != null) {
      print(current.data);
      current = current.next;
    }
    // print ("Size: $size");
  }


  void insert_at_front(int data)
  {
    Node newNode = Node(data);
    if(head==null)
    {
      head =tail =newNode;
    }
    else
    {
      link(newNode, head);
      head=newNode;
    }
    ++size;


  }
  void insert_at_end(int data)
  {
    Node newNode = Node(data);
    if(head==null)
    {
      head =tail =newNode;
    }
    else
    {
      link(tail, newNode);
      tail=newNode;
    }
    ++size;

  }
  void delete_front()
  {
    if(head==null)
    return;
    else if (head==tail)
    {
      head=tail=null;
    }
    else
    {
      head =head!.next;
      head?.prev=null;


    }
    size--;
  }
  void delete_end()
  {
     if(head==null)
    return;
    else if (head==tail)
    {
      head=tail=null;
    }
    else
    {
      tail=tail?.prev;
      tail?.next=null;
      

    }
size--;
  }
   void delete_all_nodes_with_key(int key) {
    Node? current = head;
    while (current != null) {
      Node? nextNode = current.next;
      if (current.data == key) {
        if (current == head) {
          delete_front();
        } else if (current == tail) {
          delete_end();
        } else {
          link(current.prev, current.next);
          size--;
        }
      }
      current = nextNode;
    }
  }
  void delete_even_positions()
  {
    if(head==null)
    return;
    if(head==tail)
    {
      return;
    }
    else
    {
      Node? cur=head;
      int ctr=1;
      while(cur!=null){
      Node? nextNode = cur.next;
      if(ctr%2==0)
      {
        link(cur.prev, cur.next);
        size--;

      }
      cur=nextNode;
      ++ctr;
    }
    }
  }
  bool is_palindrome()
{
if(head==null) return false;
if(head==tail) return true;
else{
  Node? left = head;
  Node? right = tail;
  int i=0;
  while (i < size ~/ 2) {
    if (left?.data != right?.data) {
        return false;
    }
    left = left?.next;
    right = right?.prev;
    i++;
  }
  return true;
}
}
int find_the_middle()
{
  int x=-1;
  if(head==null)return-1;
  if(head==tail)return head!.data;
  else
  {
    while(!(head==tail||head!.next==tail))
    {
          x=tail!.data;      
    }
  }
  return x;
}
}

void main() {
  DoubleLinkedList list = DoubleLinkedList();
    list.insert_at_end(0);
    list.insert_at_end(0);
    list.insert_at_end(1);
  //   list.insert_at_end(2);
  // list.insert_at_end(2);
  //   list.insert_at_end(1);

  
  print(list.find_the_middle());
  list.display();

  // list.delete_all_nodes_with_key(10);
  // list.delete_all_nodes_with_key(30);

  // list.display();
}