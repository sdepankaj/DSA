/**
 * SHIFT ZEROS TO THE END (Move Zeroes) - Step-by-Step Tutorial
 * 
 * PROBLEM: Given an integer array `nums`, move all `0`s to the end of it 
 * while maintaining the relative order of the non-zero elements.
 * 
 * CONSTRAINT: You must do this in-place without making a copy of the array!
 * 
 * Example: Input: [0, 1, 0, 3, 12] -> Output: [1, 3, 12, 0, 0]
 * 
 * APPROACH (Two Pointers Pattern):
 * 1. We use a pointer `nonZeroIdx` acting as a "snowplow" that collects non-zero numbers 
 *    and shoves them to the front of the array.
 * 2. We loop through the array with a normal `i` pointer.
 * 3. Whenever `nums[i]` is NOT zero, we swap it with the element at `nonZeroIdx`, 
 *    and then we increase `nonZeroIdx` by 1.
 * 4. This naturally pushes all zeros to the back while keeping non-zeros in order.
 */

function moveZeroes(nums) {
    let nonZeroIdx = 0; // Points to where the next non-zero should go
    
    // STEP 1: Push all non-zeros to the front
    for (let i = 0; i < nums.length; i++) {
        if (nums[i] !== 0) {
            // Swap the non-zero element to the front
            // (If nonZeroIdx == i, it swaps with itself, doing nothing safely)
            let temp = nums[nonZeroIdx];
            nums[nonZeroIdx] = nums[i];
            nums[i] = temp;
            
            nonZeroIdx++;
        }
    }
    
    // The array is modified in-place, so we don't strictly need to return it, 
    // but returning helps for logging in our test cases.
    return nums;
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N) because we iterate through the array exactly once.
 * - Space Complexity: O(1) because we swap in-place and use no extra arrays/lists.
 * - "In-Place" constraint: This is the most critical part of the interview question.
 *   If you try to create a new array, the interviewer will fail you on this question.
 */

// --- TEST CASES ---
console.log("Input: [0, 1, 0, 3, 12] -> Output:", moveZeroes([0, 1, 0, 3, 12])); // [1, 3, 12, 0, 0]
console.log("Input: [0] -> Output:", moveZeroes([0])); // [0]
console.log("Input: [4, 2, 4, 0, 0, 1] -> Output:", moveZeroes([4, 2, 4, 0, 0, 1])); // [4, 2, 4, 1, 0, 0]
console.log("Input: [1, 2, 3] -> Output:", moveZeroes([1, 2, 3])); // [1, 2, 3] (Already good)
