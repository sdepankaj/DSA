/**
 * UNIQUE SORTED ELEMENTS (Remove Duplicates from Sorted List) - Step-by-Step Tutorial
 * 
 * PROBLEM: Given an integer list `nums` sorted in non-decreasing order, 
 * remove the duplicates IN-PLACE such that each unique element appears only once. 
 * The relative order of the elements should be kept the same. 
 * Return the number of unique elements.
 */

void main() {
  testUniqueElements([1, 1, 2]);
  testUniqueElements([0, 0, 1, 1, 1, 2, 2, 3, 3, 4]);
  testUniqueElements([7, 7, 7, 7]);
  testUniqueElements([1, 2, 3, 4, 5]);
}

void testUniqueElements(List<int> arr) {
  print("Original: \$arr");
  
  // Create a copy of the list because we are modifying it in place, 
  // and we want to see the modifications! (Normally in an interview you use the actual list)
  List<int> nums = List.from(arr);
  int k = countUniqueSortedElements(nums);
  
  print("Returned unique count: $k");
  print("Modified List (first $k elements): ${nums.sublist(0, k)}");
  print("-" * 30);
}

int countUniqueSortedElements(List<int> nums) {
  // Edge case: empty list
  if (nums.isEmpty) return 0;

  // The first element is always unique, so the next unique element 
  // we find goes into index 1.
  int uniqueIdx = 1;

  // Loop through the list to find new unique elements
  for (int i = 1; i < nums.length; i++) {
    // If the current element is different from the last unique element we saved
    if (nums[i] != nums[uniqueIdx - 1]) {
      // Overwrite the next available unique slot
      nums[uniqueIdx] = nums[i];
      
      // Move our unique slot pointer up
      uniqueIdx++;
    }
  }

  // The pointer uniqueIdx now tells us exactly how many unique numbers exist
  return uniqueIdx;
}

/**
 * INTERVIEW TIPS (Dart Edition):
 * - Modifying lists in-place is a very common requirement because creating a new list uses Extra Space.
 * - This approach is very similar to "Move Zeroes" - it uses the Two Pointers pattern.
 * - Make sure you emphasize the O(N) Time and O(1) Space characteristics to your interviewer.
 */
