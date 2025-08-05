import 'dart:convert';
import 'dart:math';

class DataUtils {
  // BUG 51: Inefficient sorting algorithm - O(n²)
  static List<int> bubbleSort(List<int> list) {
    List<int> sortedList = List.from(list);
    int n = sortedList.length;
    
    for (int i = 0; i < n - 1; i++) {
      for (int j = 0; j < n - i - 1; j++) {
        if (sortedList[j] > sortedList[j + 1]) {
          // BUG 52: Inefficient swapping
          int temp = sortedList[j];
          sortedList[j] = sortedList[j + 1];
          sortedList[j + 1] = temp;
        }
      }
    }
    return sortedList;
  }
  
  // BUG 53: Memory leak - creating unnecessary objects
  static String processLargeData(List<String> data) {
    String result = "";
    for (String item in data) {
      // BUG 54: String concatenation in loop (inefficient)
      result += item + ",";
      
      // BUG 55: Creating new objects in loop
      List<String> tempList = [];
      tempList.add(item.toUpperCase());
      tempList.add(item.toLowerCase());
      
      // BUG 56: Unused variable
      String unused = tempList.join("-");
    }
    return result;
  }
  
  // BUG 57: Infinite recursion potential
  static int fibonacci(int n) {
    if (n <= 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2); // No memoization
  }
  
  // BUG 58: Resource not closed properly
  static Future<String> readLargeFile(String path) async {
    // Simulating file reading without proper resource management
    List<String> lines = [];
    for (int i = 0; i < 1000000; i++) {
      lines.add("Line $i");
    }
    return lines.join("\n");
  }
  
  // BUG 59: Race condition in concurrent operations
  static int counter = 0;
  static void incrementCounter() {
    // BUG 60: Not thread-safe
    int temp = counter;
    temp++;
    counter = temp;
  }
  
  // BUG 61: Logic error in calculation
  static double calculatePercentage(int part, int total) {
    // BUG 62: Division by zero not handled
    return (part / total) * 100;
  }
  
  // BUG 63: Off-by-one error
  static List<T> getLastNItems<T>(List<T> list, int n) {
    if (list.isEmpty) return [];
    
    int startIndex = list.length - n;
    if (startIndex < 0) startIndex = 0;
    
    // BUG 64: Should be list.length, not list.length - 1
    return list.sublist(startIndex, list.length - 1);
  }
  
  // BUG 65: Inefficient search algorithm
  static bool linearSearch(List<int> list, int target) {
    for (int i = 0; i < list.length; i++) {
      if (list[i] == target) {
        return true;
      }
    }
    return false;
  }
  
  // BUG 66: Memory intensive operations
  static List<List<int>> generateMatrix(int size) {
    List<List<int>> matrix = [];
    
    for (int i = 0; i < size; i++) {
      List<int> row = [];
      for (int j = 0; j < size; j++) {
        // BUG 67: Expensive operation in nested loop
        row.add(Random().nextInt(1000));
      }
      matrix.add(row);
    }
    
    // BUG 68: Creating unnecessary copy
    List<List<int>> copy = [];
    for (List<int> row in matrix) {
      copy.add(List.from(row));
    }
    
    return copy;
  }
  
  // BUG 69: Improper error handling
  static Map<String, dynamic> parseJson(String jsonString) {
    try {
      return json.decode(jsonString);
    } catch (e) {
      // BUG 70: Swallowing exceptions without proper logging
      return {};
    }
  }
  
  // BUG 71: Inefficient data structure usage
  static bool hasDuplicates(List<String> items) {
    for (int i = 0; i < items.length; i++) {
      for (int j = i + 1; j < items.length; j++) {
        if (items[i] == items[j]) {
          return true;
        }
      }
    }
    return false;
  }
  
  // BUG 72: Potential stack overflow
  static int factorial(int n) {
    if (n <= 1) return 1;
    return n * factorial(n - 1); // No tail recursion optimization
  }
  
  // BUG 73: Inefficient string operations
  static String reverseString(String input) {
    String result = "";
    for (int i = input.length - 1; i >= 0; i--) {
      result += input[i]; // String concatenation in loop
    }
    return result;
  }
  
  // BUG 74: Logic error in boundary conditions
  static List<int> generateRange(int start, int end) {
    List<int> range = [];
    
    // BUG 75: Wrong condition for descending range
    if (start > end) {
      for (int i = start; i >= end; i--) {
        range.add(i);
      }
    } else {
      // BUG 76: Should be i <= end, not i < end
      for (int i = start; i < end; i++) {
        range.add(i);
      }
    }
    
    return range;
  }
}