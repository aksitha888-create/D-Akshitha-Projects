// ============================================================
// Minor Project 2 : Transaction Queue Management
// Student Name    : D Akshitha
// Language        : SystemVerilog
// Description     : Uses an integer queue to store transactions
//                   and demonstrates push_back, push_front,
//                   pop_front, insert and delete operations.
// ============================================================

module transaction_queue;

  // 1. Declare an integer queue
  int txn_q[$];
  int removed;

  // Prints the queue contents after every operation
  task automatic show_queue(input string op);
    $write("%-32s : { ", op);
    foreach (txn_q[i])
      $write("%0d ", txn_q[i]);
    $display("}  size = %0d", txn_q.size());
  endtask

  initial begin
    $display("=================================================================");
    $display("            PROJECT 2 : TRANSACTION QUEUE MANAGEMENT");
    $display("=================================================================");
    $display("Student Name : D Akshitha");
    $display("=================================================================");

    // 2. Insert 5 transactions using push_back()
    txn_q.push_back(101); show_queue("push_back(101)");
    txn_q.push_back(102); show_queue("push_back(102)");
    txn_q.push_back(103); show_queue("push_back(103)");
    txn_q.push_back(104); show_queue("push_back(104)");
    txn_q.push_back(105); show_queue("push_back(105)");

    // 3. Insert one additional transaction using push_front()
    txn_q.push_front(100);
    show_queue("push_front(100)");

    // 4. Remove one transaction using pop_front()
    removed = txn_q.pop_front();
    show_queue($sformatf("pop_front() -> removed %0d", removed));

    // 5. Insert a transaction at a specified index using insert()
    txn_q.insert(2, 250);
    show_queue("insert(2, 250)");

    // 6. Delete an element using delete()
    txn_q.delete(4);
    show_queue("delete(4)");

    // 8. Display the final number of transactions
    $display("-----------------------------------------------------------------");
    $display("Final number of transactions = %0d", txn_q.size());
    $display("=================================================================");
    $finish;
  end

endmodule
