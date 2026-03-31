/**
 * MISSING NUMBER HUNT - Step-by-Step Tutorial
 * 
 * PROBLEM: Given an array containing 'n' distinct numbers taken from 0, 1, 2, ..., n,
 * find the one that is missing from the array.
 * 
 * Example 1: Input: [3, 0, 1] -> Output: 2 (n=3, expecting 0, 1, 2, 3)
 * Example 2: Input: [0, 1] -> Output: 2 (n=2, expecting 0, 1, 2)
 * Example 3: Input: [9, 6, 4, 2, 3, 5, 7, 0, 1] -> Output: 8
 * 
 * APPROACH (The "Math" Way / Gauss Formula):
 * 1. Let 'n' be the length of the array. The array is SUPPOSED to contain 
 *    all numbers from 0 up to 'n'.
 * 2. Calculate the EXPECTED sum of numbers from 0 to 'n' using the formula:
 *    Sum = n * (n + 1) / 2
 * 3. Calculate the ACTUAL sum of the numbers currently in your array.
 * 4. Expected Sum - Actual Sum = The missing number!
 */

function findMissingNumber(nums) {
    const n = nums.length;
    
    // STEP 1: Calculate the expected sum using Gauss's formula
    const expectedSum = (n * (n + 1)) / 2;
    
    // STEP 2: Calculate the actual sum of the numbers in the array
    let actualSum = 0;
    for (let i = 0; i < n; i++) {
        actualSum += nums[i];
    }
    
    // Alternatively, you can use reduce: 
    // const actualSum = nums.reduce((acc, curr) => acc + curr, 0);

    // STEP 3: The difference is our missing number
    return expectedSum - actualSum;
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N) because we only loop through the array once to find the actual sum.
 * - Space Complexity: O(1) because we only use two variables for the sums, no extra arrays/maps.
 * 
 * ALTERNATIVE APPROACH (XOR - Bit Manipulation):
 * - If you initialize a variable to 'n' and XOR it with every index and every value,
 *   the result will be the missing number. (Time O(N), Space O(1)).
 *   Interviewers love the Math approach but will be extremely impressed if you mention XOR!
 */

// --- TEST CASES ---
console.log("Input: [3, 0, 1] -> Output:", findMissingNumber([3, 0, 1])); // Expected: 2
console.log("Input: [0, 1] -> Output:", findMissingNumber([0, 1])); // Expected: 2
console.log("Input: [9, 6, 4, 2, 3, 5, 7, 0, 1] -> Output:", findMissingNumber([9, 6, 4, 2, 3, 5, 7, 0, 1])); // Expected: 8
