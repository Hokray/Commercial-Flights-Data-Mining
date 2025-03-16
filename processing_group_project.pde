//MAIN METHOD

//goals for this week need to get a github up and learn how to use it
//aswell as getting the program to read the data from a csv and sort that data into classes

Table table;
ArrayList<readingData> dataList = new ArrayList<>();
PFont stdFont;
int cntNumFl = 0; //Counting the number of flights in total
int pages = 0;    //Pages to show the information

String userInput = "";  // Stores the typed number
boolean inputActive = true; // Controls if the input field is active
int storedNumber = 0;  // Variable to store the final number entered by the user
int boxX = 220;
int boxY = 25;
int boxWidth = 50;
int boxHeight = 40;


void setup()
{
  size(1280, 720); // Optional if you want a window
  stdFont = loadFont("AgencyFB-Bold-18.vlw");

  // Load the CSV file
  table = loadTable("flights_full.csv", "header");

  cntNumFl = table.getRowCount();
  println(cntNumFl + " total number of rows in table");

  for (TableRow row : table.rows()) //not really sure what this means just copied it from the processig webpage
  {
    readingData dataProcessor = new readingData(row);
    //dataProcessor.printData();
    dataList.add(dataProcessor);
  }

  dataList.get(0).printData();
}

void draw() {
  background(0);
  textFont(stdFont);
  int textPrY = 20; // Starting point of printing the flights - Y coordinate

  //counting the number of "pages" so all the fliets will fit in
  int pages = int(cntNumFl/20);

  text("Click to enter a page number ", 50, 50);
  text("between 1 - " + pages, 80, 70);
  noStroke();
  fill(255);
  rect(boxX, boxY, boxWidth, boxHeight, 10);

  // Displaing input text
  fill(0);
  text(userInput, boxX + 15, boxY + 27);

  fill(255);
  text("Number entered: " + storedNumber, 50, 150);

  if (storedNumber >= 1 && storedNumber <= pages) {
    for (int i = storedNumber * 20 - 1; i < storedNumber * 20+ 20; i++) {
      readingData data = dataList.get(i);
      text(i+1 +")  "+ data.airline + " " + data.flNumber + ". Departing " + data.departureState + " and arriving at " + data.arrivalState, 400, textPrY);
      textPrY += 35;
    }
  }
}

void mousePressed() {
  // Check if the mouse is inside the rectangle
  if (mouseX > boxX && mouseX < boxX + boxWidth && mouseY > boxY && mouseY < boxY + boxHeight) {
    inputActive = true; // Activate input when clicked inside the box
  } else {
    inputActive = false; // Deactivate input if click is outside the box
  }
}

// Capture keyboard input
void keyPressed() {
  if (inputActive) {
    // Only allow numeric characters (0-9)
    if (key >= '0' && key <= '9') {
      userInput += key; // Add the character to the user input
    }
    // Backspace removes the last character
    else if (key == BACKSPACE && userInput.length() > 0) {
      userInput = userInput.substring(0, userInput.length() - 1); // Remove last character
    }
    // When Enter is pressed, store the input number
    else if (key == ENTER || key == RETURN) {
      if (userInput.length() > 0) {
        storedNumber = int(userInput); // Convert the string to an integer
        userInput = ""; // Clear the input field after storing the number
      }
    }
  }
}


  
}

void draw() {
    background(0);
    textFont(stdFont);
    readingData data0 = dataList.get(0);
    readingData data1 = dataList.get(1);
    readingData data2 = dataList.get(2);
    text("" + data0.airline + " " + data0.flNumber + ". Departing " + data0.departureState + " and arriving at " + data0.arrivalState, 100, 100);
    text("" + data1.airline + " " + data1.flNumber + ". Departing " + data1.departureState + " and arriving at " + data1.arrivalState, 100, 150);
    text("" + data2.airline + " " + data2.flNumber + ". Departing " + data2.departureState + " and arriving at " + data2.arrivalState, 100, 200);
}

