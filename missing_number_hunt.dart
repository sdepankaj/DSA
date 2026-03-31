/**
 * MISSING NUMBER HUNT - Step-by-Step Tutorial (Dart Version)
 * 
 * PROBLEM: Given a List containing 'n' distinct numbers taken from 0, 1, 2, ..., n,
 * find the one that is missing from the list.
 * 
 * Example: Input: [3, 0, 1] -> Output: 2 (n=3, expecting 0, 1, 2, 3)
 * 
 * APPROACH (The "Math" Way / Gauss Formula):
 * 1. Let 'n' be the length of the array. The array is SUPPOSED to contain 
 *    all numbers from 0 up to 'n'.
 * 2. Calculate the EXPECTED sum of numbers from 0 to 'n' using the formula:
 *    Sum = n * (n + 1) / 2
 * 3. Calculate the ACTUAL sum of the numbers currently in your array.
 * 4. Expected Sum - Actual Sum = The missing number!
 */

void main() {
  // --- TEST CASES ---
  final tests = [
    [3, 0, 1], // Expected: 2 
    [0, 1],    // Expected: 2 (n=2, so expecting 0, 1, 2 but 2 is missing)
    [9, 6, 4, 2, 3, 5, 7, 0, 1] // Expected: 8
  ];

  for (final test in tests) {
    print("Input: $test -> Output: ${findMissingNumber(test)}");
  }
}

int findMissingNumber(List<int> nums) {
  int n = nums.length;
  
  // STEP 1: Calculate the expected sum using Gauss's formula
  // In Dart, we use ~/ for integer division to avoid double typing issues.
  int expectedSum = (n * (n + 1)) ~/ 2;
  
  // STEP 2: Calculate the actual sum of the numbers in the array
  int actualSum = 0;
  for (int i = 0; i < n; i++) {
    actualSum += nums[i];
  }

  // STEP 3: The difference is our missing number
  return expectedSum - actualSum;
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N) since we loop through the List only once.
 * - Space Complexity: O(1) space because we just store two variables (n, expectedSum, actualSum).
 * 
 * - ALTERNATIVE (XOR Approach): Very efficient for extremely large numbers where integer wrap-around could be an issue.
 *   XORing all numbers from 0 to n, and XORing all elements in the array will cancel out duplicates, 
 *   leaving only the missing number! 
 */
