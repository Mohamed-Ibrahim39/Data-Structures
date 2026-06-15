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
}