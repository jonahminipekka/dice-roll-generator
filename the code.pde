// Diceware-style passphrase generator — generates 5 words at once.
// Press SPACE to generate a new passphrase.

String[] words = new String[66667];
String currentPassword = "";
ArrayList<String> previousPasswords = new ArrayList<String>();

void setup() {
  size(1000, 800);
  textSize(28);
  textAlign(LEFT, CENTER);

  // Load the word list directly — assumes eff_large_wordlist.txt is in the data folder
  String[] lines = loadStrings("eff_large_wordlist.txt");

  for (int i = 0; i < lines.length; i++) {
    String[] parts = split(lines[i], '\t'); // format: 11111<TAB>word
    if (parts.length >= 2) {
      int idx = parseInt(parts[0]);
      if (idx >= 0 && idx < words.length) {
        words[idx] = parts[1];
      }
    }
  }
}

void keyPressed() {
  // Only generate when SPACE is pressed
  if (key == ' ') {
    // Save the current password before creating a new one
    if (currentPassword.length() > 0) {
      previousPasswords.add(currentPassword);
      if (previousPasswords.size() > 12) {
        previousPasswords.remove(0);
      }
    }
    generateFiveWords();
  }
}

void generateFiveWords() {
  currentPassword = "";
  for (int w = 0; w < 5; w++) {
    String lookupString = "";
    for (int i = 0; i < 5; i++) {
      lookupString += int(random(1, 7)); // dice roll 1–6
    }
    int index = parseInt(lookupString);
    String chosen = words[index];
    if (chosen == null) chosen = "????"; // fallback
    currentPassword += chosen;
    if (w < 4) currentPassword += " ";
  }
}

void draw() {
  background(240);
  fill(30);

  // Display current password centered at top
  textAlign(CENTER, TOP);
  textSize(36);
  text(currentPassword, width / 2, 40);

  // Show previous passwords with dots on the left
  textAlign(LEFT, CENTER);
  textSize(20);
  float startY = 120;
  float gap = 36;

  for (int i = 0; i < previousPasswords.size(); i++) {
    float y = startY + i * gap;
    fill(80);
    ellipse(50, y, 12, 12); // dot
    fill(30);
    text(previousPasswords.get(previousPasswords.size() - 1 - i), 70, y);
  }
}
