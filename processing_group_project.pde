//MAIN METHOD    //CHANGE BACKGROUND TO be an IMAGE!!! download some image find in WWW
import java.util.*;

//another good idea for implementation is that for the graphs, if the mouse is over one of the bar chart for example, it will show some stroke and on the bottom it will tell the full information?

//GLOBAL VARIABLES DECLARATIONS
Table table;
ArrayList<readingData> dataList = new ArrayList<>();
PFont stdFont;
Graphs graph;
Screen screenGraph;
Screen screenSearch;
Screen screenMain;
int cntNumFl = 0; //Counting the number of flights in total
int pages = 0;    //Pages to show the information

String userInput = "";  // Stores the typed number
boolean inputActive = true; // Controls if the input field is active
int storedNumber = 0;  // Variable to store the final number entered by the user
int boxX = 220;
int boxY = 25;
int boxWidth = 50;
int boxHeight = 40;
int currentScreen = 1;   // id if current screen (starts on screen 1 for now) 


//setup method (only one call to setup the program!)
void setup()
{
  size(1280, 720); // WINDOW SIZE(definite!)
  stdFont = loadFont("AgencyFB-Bold-18.vlw");

  // Load the CSV file
  table = loadTable("flights_full.csv", "header");

  cntNumFl = table.getRowCount();
  println(cntNumFl + " total number of rows in table");

  for (TableRow row : table.rows()) //not really sure what this means just copied it from the processig webpage
  {
    readingData dataProcessor = new readingData(row);
    dataList.add(dataProcessor);
  }
    
  //  String destination = dataProcessor.destinationAirport;
    
  //  Integer freq = graph.destinationFrequencies.get(destination);
  //  if (freq == null) freq = 0;
  //  freq++;
  //  graph.destinationFrequencies.put(destination, freq);
  //}
  
  //The ordered (by descending order) HashMap
  //sortedDestinationFrequencies = sortByValue(destinationFrequencies);  
  
  // this block of code (for- each loop) print the 10 most visited airports [CAUSE ERROR]
  //int i = 0;
  //for (String airport : graph.sortedDestinationFrequencies.keySet())
  //{
  //  if (i == 10) break;
  //  String key = airport.toString();
  //  Integer value = graph.destinationFrequencies.get(airport);
  //  System.out.println(key + " " + value);
  //  ++i;
  //}
  
  //print data in the terminal
  dataList.get(0).printData();
  
  
  //create the graphs
  graph = new Graphs(); //bar chart (the only we have for now)
  graph.loadGraphData(dataList); 
  
  
  
  
  
  // WE CREATE THE SCREENS AT THE END (for it to work properly!)
  // create the screens
  screenMain = new Screen(1, color(173,216, 230)); //Menu Screen
  screenSearch = new Screen(2, color(173,216, 230)); //Filter System Screen
  screenGraph = new Screen(3, color(173,216, 230)); //Graphs Screen
 
}

//MAIN DRAW
void draw()
{
   if (currentScreen == 1)
   {
     screenMain.draw();
   }
  else if (currentScreen == 2) 
  {
    screenSearch.draw();
  }
  else if (currentScreen == 3) 
  {
    screenGraph.draw();
  }
}


//this Method accept input from the user(mouseClick) (MAINLY FOR WIDGET USE!)
void mousePressed() 
{
  // Check if the mouse is inside the rectangle
  if (mouseX > boxX && mouseX < boxX + boxWidth && mouseY > boxY && mouseY < boxY + boxHeight) {
    inputActive = true; // Activate input when clicked inside the box
  } else {
    inputActive = false; // Deactivate input if click is outside the box
  }
  if (screenMain.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 1) currentScreen = 3;
  if (screenMain.widgets.get(1).onWidget(mouseX, mouseY) && currentScreen == 1) currentScreen = 2;
  if (screenSearch.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 2) currentScreen = 1;
  if (screenGraph.widgets.get(0).onWidget(mouseX, mouseY) && currentScreen == 3) currentScreen = 1;
}

// This method receive Keyboard Input from the User (to search a flight!)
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
