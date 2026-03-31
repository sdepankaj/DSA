/**
 * IS LIST IN ASCENDING ORDER - Step-by-Step Tutorial (Dart Version)
 * 
 * PROBLEM: Given a List of numbers, determine if it is sorted 
 * in strictly ascending order (each element is greater than or equal to the previous one).
 * 
 * APPROACH:
 * 1. An empty list or a list with 1 element is always considered sorted.
 * 2. We can loop through the list starting from the second element (index 1).
 * 3. Compare the current element with the previous element.
 * 4. If at any point the previous element is STRICTLY GREATER than the current element,
 *    it's not ascending, so we immediately return false (early exit).
 * 5. If we finish the entire loop without finding any out-of-order elements, return true.
 */

void main() {
  // --- TEST CASES ---
  final tests = [
    [1, 2, 4, 7, 19],
    [1, 2, 3, 4, 5],
    [1, 6, 10, 18, 2, 4, 20],
    [9, 8, 7, 6, 5],
    [1],
    <int>[] // Empty list typed as integers
  ];

  for (final test in tests) {
    print("Input: $test -> ${isAscendingOrder(test)}");
  }
}

bool isAscendingOrder(List<int> arr) {
  // Edge case: empty or single-element lists are sorted by definition
  if (arr.length <= 1) {
    return true;
  }

  // Start checking from the second element (index 1)
  for (int i = 1; i < arr.length; i++) {
    // Look backwards: if the previous element is strictly greater than the current one
    if (arr[i - 1] > arr[i]) {
      return false; // Found a violation, stop searching immediately!
    }
  }

  // If we checked all pairs and found no violations, it must be sorted
  return true;
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N) because we look at each element exactly once.
 * - Space Complexity: O(1) because we only use a counter variable (i).
 * - Best Case vs Worst Case: 
 *   - Best Case is O(1) time if the second element is already smaller than the first.
 *   - Worst Case is O(N) time if the list is indeed sorted or out of order at the very end.
 */
