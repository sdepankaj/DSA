/**
 * SORT VOWELS IN A STRING - Step-by-Step Tutorial (Dart Version)
 * 
 * PROBLEM: Given a string, sort ONLY the vowels (a, e, i, o, u and their uppercase counterparts).
 * Consonants must stay in their original positions.
 * 
 * APPROACH: 
 * 1. Define what a vowel is.
 * 2. Extract all vowels found in the string.
 * 3. Sort those vowels (by ASCII value).
 * 4. Put them back into the string, but only in the positions where vowels used to be.
 */

void main() {
  final input = "lEetcOde";
  final result = sortVowelsStepByStep(input);
  
  print("Input: '$input' -> Output: '$result'");
  // Expected: 'lEOtcede'
  
  print("Input: 'Hello World' -> Output: '${sortVowelsStepByStep("Hello World")}'");
  // Expected: 'Hello World'
}

String sortVowelsStepByStep(String s) {
  // STEP 1: Define a high-performance Set of vowels for O(1) lookup.
  // We use .runes for Dart to handle Unicode correctly, though for basic vowels
  // character codes work fine.
  final vowelsSet = "aeiouAEIOU".runes.toSet();
  
  // STEP 2: Extract all vowels from the original string.
  // We filter the runes of the string and collect them into a list.
  List<int> extractedVowels = s.runes
      .where((rune) => vowelsSet.contains(rune))
      .toList();
  
  // STEP 3: Sort the extracted vowels.
  // Dart's .sort() on a List of integers (runes) sorts by numerical value (ASCII).
  // Example: 'E' (69) < 'e' (101).
  extractedVowels.sort();
  
  // STEP 4: Build the result string efficiently.
  // We use a StringBuffer instead of repeated string concatenation (+).
  final result = StringBuffer();
  int vowelIdx = 0; // Tracks which sorted vowel to use next.

  for (final rune in s.runes) {
    if (vowelsSet.contains(rune)) {
      // If the character is a vowel, we replace it with the next sorted vowel.
      result.writeCharCode(extractedVowels[vowelIdx++]);
    } else {
      // If it's a consonant, we write the original character back.
      result.writeCharCode(rune);
    }
  }
  
  return result.toString();
}

/**
 * INTERVIEW TIPS:
 * - Time Complexity: O(N log N) – Dominant part is sorting the vowels.
 * - Space Complexity: O(N) – We store the extracted vowels and the final result.
 * - Why StringBuffer? In Dart, strings are immutable. Repeatedly adding (+) to a 
 *   string creates a new string every time, which is O(N^2). StringBuffer is O(N).
 */
