/**
 * SORT VOWELS IN A STRING - Step-by-Step Tutorial
 * 
 * PROBLEM: Given a string, sort ONLY the vowels (a, e, i, o, u and their uppercase).
 * Consonants must stay in their original positions.
 * 
 * APPROACH: 
 * 1. Define what a vowel is.
 * 2. Extract all vowels found in the string.
 * 3. Sort those vowels (by ASCII value).
 * 4. Put them back into the string, but only in the positions where vowels used to be.
 */

function sortVowelsStepByStep(s) {
    // STEP 1: Define a set of vowels for quick O(1) lookup.
    // Using a string or Set is common. Set is slightly more efficient.
    const vowelsSet = new Set(['a', 'e', 'i', 'o', 'u', 'A', 'E', 'I', 'O', 'U']);
    
    // STEP 2: Extract all vowels from the original string.
    // We convert the string to an array first (split('')).
    let extractedVowels = [];
    for (let char of s) {
        if (vowelsSet.has(char)) {
            extractedVowels.push(char);
        }
    }
    
    // STEP 3: Sort the extracted vowels.
    // In JavaScript, .sort() sorts lexicographically (by ASCII) by default.
    // Example: 'E' (69) comes before 'e' (101).
    extractedVowels.sort();
    
    // STEP 4: Build the result string.
    // We iterate through the original string again.
    let result = "";
    let vowelPointer = 0; // Tracks which sorted vowel to use next.

    for (let char of s) {
        if (vowelsSet.has(char)) {
            // If it's a vowel, we replace it with the next one from our sorted list.
            result += extractedVowels[vowelPointer];
            vowelPointer++;
        } else {
            // If it's a consonant, we keep it exactly as it was.
            result += char;
        }
    }
    
    return result;
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N log N) due to the sorting step.
 * - Space Complexity: O(N) to store the extracted vowels and build the final string.
 * - Why Set? Using a Set makes the check 'vowelsSet.has(char)' O(1) instead of O(V) where V is the number of vowels.
 */

// --- TEST CASES ---
console.log("Input: 'lEetcOde' -> Output:", sortVowelsStepByStep("lEetcOde")); // Expected: 'lEOtcede'
console.log("Input: 'Hello World' -> Output:", sortVowelsStepByStep("Hello World")); // Expected: 'Hello World'
console.log("Input: 'aeiouAEIOU' -> Output:", sortVowelsStepByStep("aeiouAEIOU")); // Expected: 'AEIOUaeiou'
