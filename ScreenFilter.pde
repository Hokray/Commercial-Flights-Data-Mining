class ScreenFilter extends Screen
{
  Widget backBtn;
  int pages = 0;    //Pages to show the informatiton
  
  int boxX = 220;
  int boxY = 25;
  int boxWidth = 50;
  int boxHeight = 40;
  
  boolean inputActive = true; // Controls if the input field is active
  String userInput = "";  // Stores the typed number
  
  //Constructor of class FilterSystem
  ScreenFilter()
  {
    super(ScreenId.Filter);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
  }
  
  
  //Draw method of class FilterSystem
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);

    textFont(stdFont);
    int textPrY = 20; // Starting point of printing the flights - Y coordinate
  
    //counting the number of "pages" so all the fliets will fit in
    int pages = int(cntNumFl/20);
  
    text("Click to enter a page number ", 50, 50);
    text("between 1 - " + pages, 80, 70);
    stroke(0);
    fill(255);
    rect(boxX, boxY, boxWidth, boxHeight, 10);
    
    // Displaing input text
    fill(0);
    text(userInput, boxX + 15, boxY + 27);
    
    fill(255);
    text("Number entered: " + storedNumber, 50, boxY + 27 + 35);
    
    text("Click to enter a departure airport code", 50, 50+70);
    stroke(0);
    fill(255);
    rect(boxX, boxY+50+70, boxWidth, boxHeight, 10);
  
  
    if (storedNumber >= 1 && storedNumber <= pages) 
    {
      for (int i = (storedNumber - 1) * 20; i < (storedNumber - 1) * 20+ 20; i++)
      {
        FlightEntry data = dataList.get(i);
        text(i+1 +")  "+ data.airline + " " + data.flNumber + ". Departing " + data.departureState + " and arriving at " + data.arrivalState, 400, textPrY);
        textPrY += 35;
      }
    }    
  }
 
   
  void mousePressed()
  {
    if (backBtn.onWidget(mouseX, mouseY)) {
      currentScreen = ScreenId.Menu;
    }
  }
  
  void keyPressed() 
  {
    if (inputActive) 
    {
      // Only allow numeric characters (0-9)
      if (key >= '0' && key <= '9') 
      {
        userInput += key; // Add the character to the user input
      }
      // Backspace removes the last character
      else if (key == BACKSPACE && userInput.length() > 0)
      {
        userInput = userInput.substring(0, userInput.length() - 1); // Remove last character
      }
      // When Enter is pressed, store the input number
      else if (key == ENTER || key == RETURN) 
      {
        if (userInput.length() > 0) 
        {
          storedNumber = int(userInput); // Convert the string to an integer
          userInput = ""; // Clear the input field after storing the number
        }
      }
    }
  }
  
  
}
