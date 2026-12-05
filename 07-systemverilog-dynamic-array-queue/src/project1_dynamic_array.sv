// ============================================================
// Minor Project 1 : Dynamic Memory Allocation and Resizing
// Student Name    : D Akshitha
// Language        : SystemVerilog
// Description     : Allocates a dynamic array of 10 elements,
//                   fills it, then resizes it to 15 elements
//                   while preserving the original 10 values.
// ============================================================

module dynamic_array_resize;

  // 1. Declare a dynamic array
  int dyn_arr[];

  initial begin
    $display("=================================================");
    $display("   PROJECT 1 : DYNAMIC MEMORY ALLOCATION & RESIZE");
    $display("=================================================");
    $display("Student Name : D Akshitha");
    $display("=================================================");

    // 2. Allocate memory for 10 elements using new[]
    dyn_arr = new[10];
    $display("\nMemory allocated for %0d elements", dyn_arr.size());

    // 3. Store values in all 10 locations
    foreach (dyn_arr[i])
      dyn_arr[i] = (i + 1) * 10;      // 10, 20, ... 100

    // 4. Display the array contents
    $display("\nInitial array contents (size = %0d):", dyn_arr.size());
    foreach (dyn_arr[i])
      $display("  dyn_arr[%0d] = %0d", i, dyn_arr[i]);

    // 5 & 6. Resize from 10 to 15 elements, preserving existing data.
    // new[15](dyn_arr) allocates 15 locations and copies the old
    // contents into the first 10.
    dyn_arr = new[15](dyn_arr);
    $display("\nArray resized to %0d elements (old data preserved)", dyn_arr.size());

    // 7. Store additional data in the newly allocated locations (10..14)
    for (int i = 10; i < dyn_arr.size(); i++)
      dyn_arr[i] = (i + 1) * 10;      // 110, 120, ... 150

    // 8. Display the final array and its size
    $display("\nFinal array contents:");
    foreach (dyn_arr[i])
      $display("  dyn_arr[%0d] = %0d%s", i, dyn_arr[i],
               (i >= 10) ? "   <-- new" : "");
    $display("\nFinal array size = %0d", dyn_arr.size());

    // Release the memory
    dyn_arr.delete();
    $display("Memory released, size now = %0d", dyn_arr.size());
    $display("=================================================");
    $finish;
  end

endmodule
