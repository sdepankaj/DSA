/**
 * SHIFT ZEROS TO THE END (Move Zeroes) - Step-by-Step Tutorial (Dart Version)
 * 
 * PROBLEM: Given an integer list `nums`, move all `0`s to the end of it 
 * while maintaining the relative order of the non-zero elements.
 * 
 * CONSTRAINT: You must do this in-place without making a copy of the list.
 */

void main() {
  // Test cases (Note: we use modifiable lists in Dart instead of const lists)
  var tests = [
    [0, 1, 0, 3, 12],
    [0],
    [4, 2, 4, 0, 0, 1],
    [1, 2, 3]
  ];

  for (var test in tests) {
    print("Input (before sorting): $test");
    // We pass the list to the function which modifies it IN PLACE
    moveZeroes(test);
    print("Output (after sorting):  $test");
    print("-" * 20); // Divider for output readability
  }
}

void moveZeroes(List<int> nums) {
  int nonZeroIdx = 0; // Points to where the next non-zero should go
  
  // Example tracing [0, 1, 0, 3, 12]
  // loop i=0 (val 0): skip
  // loop i=1 (val 1): swap nonZeroIdx(0) and i(1) -> [1, 0, 0, 3, 12], nonZeroIdx=1
  // loop i=2 (val 0): skip
  // loop i=3 (val 3): swap nonZeroIdx(1) and i(3) -> [1, 3, 0, 0, 12], nonZeroIdx=2
  // loop i=4 (val 12): swap nonZeroIdx(2) and i(4) -> [1, 3, 12, 0, 0], nonZeroIdx=3
  
  for (int i = 0; i < nums.length; i++) {
    if (nums[i] != 0) {
      // In Dart, we can swap elements using a simple temp variable
      int temp = nums[nonZeroIdx];
      nums[nonZeroIdx] = nums[i];
      nums[i] = temp;
      
      nonZeroIdx++; // Move the pointer forward when a swap happens
    }
  }
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N) because we iterate through the logic one time exactly.
 * - Space Complexity: O(1) - The critical rule! We edit the original list.
 * 
 * - The "Snowplow" Analogy: Explain this pattern to your interviewer. The 'nonZeroIdx' 
 *   pointer acts like a snowplow pushing all non-zero numbers to the very front of the 
 *   array, leaving all zeroes in its wake towards the end.
 */
