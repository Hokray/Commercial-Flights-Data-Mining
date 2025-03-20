//MAIN METHOD

//goals for this week need to get a github up and learn how to use it
//aswell as getting the program to read the data from a csv and sort that data into classes
import java.util.*;

Table table;
ArrayList<readingData> dataList = new ArrayList<>();
PFont stdFont;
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
HashMap<String, Integer> destinationFrequencies = new HashMap();
Map<String, Integer> sortedDestinationFrequencies;

HashMap<String, Integer> sortByValue(HashMap<String, Integer> hm) {
        // Create a list from elements of HashMap
        List<Map.Entry<String, Integer> > list =
        
               new LinkedList<Map.Entry<String, Integer> >(hm.entrySet());

        // Sort the list
        Collections.sort(list, new Comparator<Map.Entry<String, Integer> >() {
            public int compare(Map.Entry<String, Integer> o1, 
                               Map.Entry<String, Integer> o2) {
                return (o2.getValue()).compareTo(o1.getValue());
            }
        });
        
        // put data from sorted list to hashmap 
        HashMap<String, Integer> temp = new LinkedHashMap<String, Integer>();
        for (Map.Entry<String, Integer> aa : list) {
            temp.put(aa.getKey(), aa.getValue());
        }
        return temp;
}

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
    
    String destination = dataProcessor.destinationAirport;
    
    Integer freq = destinationFrequencies.get(destination);
    if (freq == null) freq = 0;
    freq++;
    destinationFrequencies.put(destination, freq);
  }
  
  sortedDestinationFrequencies = sortByValue(destinationFrequencies);  
  
  int i = 0;
  for (String airport : sortedDestinationFrequencies.keySet()) {
    if (i == 10) break;
    String key = airport.toString();
    Integer value = destinationFrequencies.get(airport);
    System.out.println(key + " " + value);
    ++i;
  }

  dataList.get(0).printData();
  
  // create the screens
  screenMain = new Screen(1, 180);
  screenSearch = new Screen(2, 0);
  screenGraph = new Screen(3, 0);
}
void draw() {
  screenMain.draw();
  screenSearch.draw();
  screenGraph.draw();
}

void mousePressed() {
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
