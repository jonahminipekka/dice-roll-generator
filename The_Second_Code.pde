// Diceware-style passphrase generator — generates 5 words at once.
// SPACE = generate new passphrase
// C = capitalize 5 random letters in the current passphrase

String[] words = new String[66667];
String currentPassword = "";
ArrayList<String> previousPasswords = new ArrayList<String>();

void setup() {
  size(1000, 800);
  textSize(28);
  textAlign(LEFT, CENTER);

  // load wordlist
  String[] lines = null;
  try {
    lines = loadStrings("eff_large_wordlist.txt");
  } catch (Exception e) {
    println("Error loading wordlist: " + e);
  }
  if (lines == null) {
    println("Could not load eff_large_wordlist.txt — please put it in the sketch 'data' folder.");
  } else {
    for (int i = 0; i < lines.length; i++) {
      String[] parts = split(lines[i], '\t');
      if (parts.length >= 2) {
        int idx = -1;
        try {
          idx = parseInt(parts[0]);
        } catch (Exception e) {
          idx = -1;
        }
        if (idx >= 0 && idx < words.length) {
          words[idx] = parts[1];
        }
      }
    }
    println("Loaded " + lines.length + " lines from wordlist.");
  }
}

void keyPressed() {
  // SPACE → generate new passphrase
  if (key == ' ') {
    if (currentPassword.length() > 0) {
      previousPasswords.add(currentPassword);
      if (previousPasswords.size() > 12) previousPasswords.remove(0);
    }
    generateFiveWords();
  }

  // C → capitalize 5 random letters
  if (key == 'c' || key == 'C') {
    capitalizeFiveRandomLetters();
  }
}

void generateFiveWords() {
  currentPassword = "";
  for (int w = 0; w < 5; w++) {
    String lookupString = "";
    for (int i = 0; i < 5; i++) {
      int die = int(random(1, 7)); // 1..6
      lookupString += die;
    }
    int index = -1;
    try {
      index = parseInt(lookupString);
    } catch (Exception e) {
      index = -1;
    }

    String chosen = null;
    if (index >= 0 && index < words.length) chosen = words[index];
    if (chosen == null) {
      chosen = "????";
    }
    currentPassword += chosen;
    if (w < 4) currentPassword += " ";
  }
  println("Generated: " + currentPassword);
}

// CAPITALIZE 5 RANDOM LETTERS IN currentPassword
void capitalizeFiveRandomLetters() {
  if (currentPassword.length() == 0) return;

  char[] chars = currentPassword.toCharArray();

  ArrayList<Integer> letterPositions = new ArrayList<Integer>();

  // collect indexes of letters only
  for (int i = 0; i < chars.length; i++) {
    if (Character.isLetter(chars[i])) {
      letterPositions.add(i);
    }
  }

  if (letterPositions.size() == 0) return;

  // choose up to 5 unique random positions
  for (int n = 0; n < 5 && letterPositions.size() > 0; n++) {
    int pick = int(random(letterPositions.size()));
    int pos = letterPositions.get(pick);

    chars[pos] = Character.toUpperCase(chars[pos]);

    letterPositions.remove(pick); // prevent duplicates
  }

  currentPassword = new String(chars);
  println("Capitalized letters: " + currentPassword);
}

void draw() {
  background(240);
  fill(30);

  // current password
  textAlign(CENTER, TOP);
  textSize(36);
  text(currentPassword, width/2, 40);

  // history
  textAlign(LEFT, CENTER);
  textSize(20);
  float startY = 120;
  float gap = 36;
  for (int i = 0; i < previousPasswords.size(); i++) {
    float y = startY + i * gap;
    fill(80);
    ellipse(50, y, 12, 12);
    fill(30);
    text(previousPasswords.get(previousPasswords.size() - 1 - i), 70, y);
  }

  // instructions
  textSize(14);
  fill(90);
  textAlign(LEFT, BOTTOM);
  text("SPACE = new passphrase   |   C = capitalize 5 random letters", 10, height - 10);
}
//I added a function that when you press c, 
//the program runs the function I wrote that 
//finds five random letters in the current 
//password and turns them into capitol letters
