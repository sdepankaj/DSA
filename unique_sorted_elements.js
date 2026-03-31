/**
 * UNIQUE SORTED ELEMENTS (Remove Duplicates from Sorted Array) - Step-by-Step Tutorial
 * 
 * PROBLEM: Given an integer array `nums` sorted in non-decreasing order, 
 * remove the duplicates IN-PLACE such that each unique element appears only once. 
 * The relative order of the elements should be kept the same. 
 * Return the number of unique elements.
 * 
 * Example: Input: [1, 1, 2] -> Output: 2 (and the array becomes [1, 2, _])
 * Example: Input: [0, 0, 1, 1, 1, 2, 2, 3, 3, 4] -> Output: 5 (array becomes [0, 1, 2, 3, 4, _, _, _, _, _])
 * 
 * APPROACH (Two Pointers Pattern):
 * 1. Because the array is sorted, any duplicates will be right next to each other.
 * 2. We use a slow pointer `uniqueIdx` that keeps track of where the NEXT unique element should go.
 * 3. We use a fast pointer `i` that iterates all the way through the array.
 * 4. We compare the current element `nums[i]` with the last unique element we found `nums[uniqueIdx - 1]`.
 * 5. If it's different, it's a new unique element! We place it at `uniqueIdx` and move `uniqueIdx` forward.
 */

function countUniqueSortedElements(nums) {
    // Edge case: empty array
    if (nums.length === 0) return 0;

    // The first element is always unique, so we start placing new unique elements at index 1
    let uniqueIdx = 1;

    // Start scanning the array from the second element
    for (let i = 1; i < nums.length; i++) {
        // Did we find a new, unique number?
        if (nums[i] !== nums[uniqueIdx - 1]) {
            // Yes! Place it in the unique slot
            nums[uniqueIdx] = nums[i];
            
            // Move the unique slot forward
            uniqueIdx++;
        }
    }

    // At the end, uniqueIdx will equal the total COUNT of unique elements we found
    return uniqueIdx;
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N) because the array is traversed exactly once by the fast pointer `i`.
 * - Space Complexity: O(1) again because we modify the original array in-place.
 * - Why does it have to already be sorted? This O(N) logic only works because being sorted 
 *   guarantees that duplicates are adjacent. If it wasn't sorted, we'd have to use a Set (O(N) space) 
 *   or sort it first (O(N log N) time).
 */

// --- TEST CASES ---
function testUniqueElements(arr) {
    console.log("Original:", [...arr]); // Copy for logging
    const k = countUniqueSortedElements(arr);
    
    // The problem statement says the remaining elements after 'k' don't matter,
    // so we slice it just to show that the first 'k' elements are indeed the unique sorted elements.
    console.log(`Returned unique count: ${k}`);
    console.log(`Modified Array (first ${k} elements):`, arr.slice(0, k));
    console.log("-".repeat(30));
}

testUniqueElements([1, 1, 2]);
testUniqueElements([0, 0, 1, 1, 1, 2, 2, 3, 3, 4]);
testUniqueElements([7, 7, 7, 7]);
testUniqueElements([1, 2, 3, 4, 5]); // Already all unique
