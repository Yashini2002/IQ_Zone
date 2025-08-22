import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> uploadQuestionsToFirebase() async {
  for (final sector in data.entries) {
    await uploadQuestionsForAField(sector.key, sector.value);
  }
}

Future<void> uploadQuestionsForAField(String field, dynamic data) async {
  await FirebaseFirestore.instance
      .collection('ListOfQuestions')
      .doc(field)
      .set(data);
}

// final data = {
//   "Flutter": {
//     "title": "Flutter",
//     "image_url":
//         "https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png",
//     "questions": {
//       "0": {
//         "correctOptionKey": "1",
//         "options": {
//           "1": "number",
//           "2": "init",
//           "3": "String",
//           "4": "bool"
//         },
//         "questionText": "Which of the following is NOT a valid Dart data type?"
//       },
//       "1": {
//         "correctOptionKey": "2",
//         "options": {
//           "1": "StatelessWidget",
//           "2": "StatefulWidget",
//           "3": "Scaffold",
//           "4": "AppBar"
//         },
//         "questionText": "Which Flutter widget is immutable and does not hold state?"
//       }
//     }
//   },
//   "Math": {
//     "title": "Math",
//     "image_url":
//         "https://cdn-icons-png.flaticon.com/512/1745/1745324.png",
//     "questions": {
//       "0": {
//         "correctOptionKey": "3",
//         "options": {
//           "1": "6",
//           "2": "7",
//           "3": "8",
//           "4": "9"
//         },
//         "questionText": "What is 2 × 4?"
//       },
//       "1": {
//         "correctOptionKey": "2",
//         "options": {
//           "1": "9",
//           "2": "16",
//           "3": "25",
//           "4": "36"
//         },
//         "questionText": "What is 4 squared?"
//       }
//     }
//   },
//   "Science": {
//     "title": "Science",
//     "image_url":
//         "https://cdn-icons-png.flaticon.com/512/2907/2907253.png",
//     "questions": {
//       "0": {
//         "correctOptionKey": "4",
//         "options": {
//           "1": "Sun",
//           "2": "Moon",
//           "3": "Earth",
//           "4": "Jupiter"
//         },
//         "questionText": "Which is the largest planet in our Solar System?"
//       },
//       "1": {
//         "correctOptionKey": "1",
//         "options": {
//           "1": "H2O",
//           "2": "CO2",
//           "3": "O2",
//           "4": "NaCl"
//         },
//         "questionText": "What is the chemical formula for water?"
//       }
//     }
//   },
//   "History": {
//     "title": "History",
//     "image_url":
//         "https://cdn-icons-png.flaticon.com/512/2965/2965879.png",
//     "questions": {
//       "0": {
//         "correctOptionKey": "2",
//         "options": {
//           "1": "1940",
//           "2": "1945",
//           "3": "1939",
//           "4": "1950"
//         },
//         "questionText": "In which year did World War II end?"
//       },
//       "1": {
//         "correctOptionKey": "3",
//         "options": {
//           "1": "Julius Caesar",
//           "2": "Napoleon Bonaparte",
//           "3": "Alexander the Great",
//           "4": "Genghis Khan"
//         },
//         "questionText": "Who was the famous king of Macedonia?"
//       }
//     }
//   },
//   "Geography": {
//   "title": "Geography",
//   "image_url": "https://cdn-icons-png.flaticon.com/512/252/252035.png",
//   "questions": {
//     "0": {
//       "correctOptionKey": "3",
//       "options": {
//         "1": "Nile",
//         "2": "Amazon",
//         "3": "Mississippi",
//         "4": "Yangtze"
//       },
//       "questionText": "Which is the longest river in the United States?"
//     },
//     "1": {
//       "correctOptionKey": "2",
//       "options": {
//         "1": "Asia",
//         "2": "Africa",
//         "3": "Europe",
//         "4": "South America"
//       },
//       "questionText": "Which continent is the Sahara Desert located in?"
//     }
//   }
// },
//   "ComputerScience": {
//   "title": "Computer Science",
//   "image_url": "https://cdn-icons-png.flaticon.com/512/1055/1055687.png",
//   "questions": {
//     "0": {
//       "correctOptionKey": "1",
//       "options": {
//         "1": "CPU",
//         "2": "GPU",
//         "3": "RAM",
//         "4": "ROM"
//       },
//       "questionText": "Which part of the computer performs most calculations?"
//     },
//     "1": {
//       "correctOptionKey": "3",
//       "options": {
//         "1": "Python",
//         "2": "HTML",
//         "3": "Java",
//         "4": "CSS"
//       },
//       "questionText": "Which programming language is platform-independent and object-oriented?"
//     }
//   }
// },


// };

final data = {
  "Primary": {
    "title": "Primary",
    "image_url": "/assets/primary.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "2",
        "options": {"1": "Cat", "2": "Dog", "3": "Fish", "4": "Bird"},
        "questionText": "Which animal is known as man's best friend?"
      },
      "1": {
        "correctOptionKey": "3",
        "options": {"1": "2", "2": "3", "3": "4", "4": "5"},
        "questionText": "How many legs does a chair usually have?"
      },
      "2": {
        "correctOptionKey": "1",
        "options": {"1": "Sun", "2": "Moon", "3": "Earth", "4": "Star"},
        "questionText": "What gives us light during the day?"
      },
      "3": {
        "correctOptionKey": "4",
        "options": {"1": "Blue", "2": "Green", "3": "Yellow", "4": "Red"},
        "questionText": "What color is a ripe tomato?"
      },
      "4": {
        "correctOptionKey": "2",
        "options": {"1": "January", "2": "February", "3": "March", "4": "April"},
        "questionText": "Which month has 28 or 29 days?"
      },
    }
  },
  "Maths": {
    "title": "Maths",
    "image_url": "/assets/math.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "3",
        "options": {"1": "6", "2": "7", "3": "8", "4": "9"},
        "questionText": "What is 2 × 4?"
      },
      "1": {
        "correctOptionKey": "2",
        "options": {"1": "9", "2": "16", "3": "25", "4": "36"},
        "questionText": "What is 4 squared?"
      },
      "2": {
        "correctOptionKey": "4",
        "options": {"1": "5", "2": "6", "3": "7", "4": "8"},
        "questionText": "What is the cube of 2?"
      },
      "3": {
        "correctOptionKey": "1",
        "options": {"1": "90°", "2": "45°", "3": "60°", "4": "180°"},
        "questionText": "What is a right angle?"
      },
      "4": {
        "correctOptionKey": "2",
        "options": {"1": "10", "2": "12", "3": "14", "4": "15"},
        "questionText": "What is 6 + 6?"
      },
    }
  },
  "Science": {
    "title": "Science",
    "image_url": "/assets/science.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "4",
        "options": {"1": "Sun", "2": "Moon", "3": "Earth", "4": "Jupiter"},
        "questionText": "Which is the largest planet in our Solar System?"
      },
      "1": {
        "correctOptionKey": "1",
        "options": {"1": "H2O", "2": "CO2", "3": "O2", "4": "NaCl"},
        "questionText": "What is the chemical formula for water?"
      },
      "2": {
        "correctOptionKey": "2",
        "options": {"1": "Skin", "2": "Lungs", "3": "Heart", "4": "Brain"},
        "questionText": "Which organ is responsible for breathing?"
      },
      "3": {
        "correctOptionKey": "3",
        "options": {"1": "Iron", "2": "Gold", "3": "Mercury", "4": "Copper"},
        "questionText": "Which metal is liquid at room temperature?"
      },
      "4": {
        "correctOptionKey": "1",
        "options": {"1": "Photosynthesis", "2": "Respiration", "3": "Transpiration", "4": "Evaporation"},
        "questionText": "What process do plants use to make food?"
      },
    }
  },
  "History": {
    "title": "History",
    "image_url": "/assets/history.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "2",
        "options": {"1": "1940", "2": "1945", "3": "1939", "4": "1950"},
        "questionText": "In which year did World War II end?"
      },
      "1": {
        "correctOptionKey": "3",
        "options": {"1": "Julius Caesar", "2": "Napoleon", "3": "Alexander the Great", "4": "Genghis Khan"},
        "questionText": "Who was the famous king of Macedonia?"
      },
      "2": {
        "correctOptionKey": "4",
        "options": {"1": "Egypt", "2": "India", "3": "Greece", "4": "Mesopotamia"},
        "questionText": "Which is called the 'Cradle of Civilization'?"
      },
      "3": {
        "correctOptionKey": "1",
        "options": {"1": "George Washington", "2": "Abraham Lincoln", "3": "John Adams", "4": "Thomas Jefferson"},
        "questionText": "Who was the first President of the USA?"
      },
      "4": {
        "correctOptionKey": "2",
        "options": {"1": "Rome", "2": "Athens", "3": "Sparta", "4": "Babylon"},
        "questionText": "Where was democracy first practiced?"
      },
    }
  },
  "Geography": {
    "title": "Geography",
    "image_url": "/assets/geography.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "3",
        "options": {"1": "Nile", "2": "Amazon", "3": "Mississippi", "4": "Yangtze"},
        "questionText": "Which is the longest river in the United States?"
      },
      "1": {
        "correctOptionKey": "2",
        "options": {"1": "Asia", "2": "Africa", "3": "Europe", "4": "South America"},
        "questionText": "Which continent is the Sahara Desert located in?"
      },
      "2": {
        "correctOptionKey": "4",
        "options": {"1": "Everest", "2": "K2", "3": "Kangchenjunga", "4": "Mount Kilimanjaro"},
        "questionText": "Which is the tallest mountain in Africa?"
      },
      "3": {
        "correctOptionKey": "1",
        "options": {"1": "Pacific", "2": "Atlantic", "3": "Indian", "4": "Arctic"},
        "questionText": "Which is the largest ocean in the world?"
      },
      "4": {
        "correctOptionKey": "3",
        "options": {"1": "Sydney", "2": "Melbourne", "3": "Canberra", "4": "Brisbane"},
        "questionText": "What is the capital of Australia?"
      },
    }
  },
  "English": {
    "title": "English",
    "image_url": "/assets.english.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "1",
        "options": {"1": "Noun", "2": "Verb", "3": "Adjective", "4": "Adverb"},
        "questionText": "Which part of speech is 'apple'?"
      },
      "1": {
        "correctOptionKey": "4",
        "options": {"1": "am", "2": "is", "3": "are", "4": "was"},
        "questionText": "Which word is in past tense?"
      },
      "2": {
        "correctOptionKey": "2",
        "options": {"1": "Good", "2": "Better", "3": "Best", "4": "Well"},
        "questionText": "Which is the comparative form of 'good'?"
      },
      "3": {
        "correctOptionKey": "3",
        "options": {"1": "She run", "2": "He go", "3": "They are playing", "4": "I going"},
        "questionText": "Which sentence is grammatically correct?"
      },
      "4": {
        "correctOptionKey": "1",
        "options": {"1": "Book", "2": "Quickly", "3": "Happy", "4": "Blue"},
        "questionText": "Which word is a noun?"
      },
    }
  },
  "IT": {
    "title": "Information Technology",
    "image_url": "/assets/IT.jpg",
    "questions": {
      "0": {
        "correctOptionKey": "1",
        "options": {"1": "CPU", "2": "GPU", "3": "RAM", "4": "ROM"},
        "questionText": "Which part of the computer performs most calculations?"
      },
      "1": {
        "correctOptionKey": "3",
        "options": {"1": "Python", "2": "HTML", "3": "Java", "4": "CSS"},
        "questionText": "Which programming language is platform-independent and object-oriented?"
      },
      "2": {
        "correctOptionKey": "2",
        "options": {"1": "Google", "2": "Microsoft", "3": "Amazon", "4": "Apple"},
        "questionText": "Which company created Windows OS?"
      },
      "3": {
        "correctOptionKey": "4",
        "options": {"1": "C", "2": "C++", "3": "Java", "4": "Python"},
        "questionText": "Which language is commonly used for AI and ML?"
      },
      "4": {
        "correctOptionKey": "1",
        "options": {"1": "Database", "2": "Browser", "3": "Compiler", "4": "Algorithm"},
        "questionText": "Which system stores and manages data?"
      },
    }
  }
};
