class ScreenFilter extends Screen
{
  Widget backBtn;
  Widget geoBtn;
  Widget barGraphBtn;
  Widget otherGraphBtn;
  int pages = 0;    //Pages to show the informatiton
  int boxX = 220;
  int boxY = 50;
  int boxWidth = 50;
  int boxHeight = 40;

  int pageNumber = 1;  // Variable to store the final number entered by the user
  
  String destinationAirportFilter = "";
  String originAirportFilter = "";
  String destinationStateFilter = "";
  String originStateFilter = "";
  String airlineFilter = "";
  
  TextInput pageInput;
  TextInput destAptInput;
  TextInput oriAptInput;
  TextInput destStateInput;
  TextInput oriStateInput;
  TextInput airlineInput;
   
  //Constructor of class FilterSystem
  ScreenFilter()
  {
    super(ScreenId.Filter);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    geoBtn = addWidget(1150, 30+100, 100, 50, 255, "Geo");
    barGraphBtn = addWidget(1150, 30+200, 100, 50, 255, "Bar Graph");
    otherGraphBtn = addWidget(1150, 30+300, 100, 50, 255, "Other Graph");
    pageInput = new TextInput(boxX, boxY, boxWidth, boxHeight, #FFFFFF, true);
    oriAptInput = new TextInput(110, boxY + 100, boxWidth, boxHeight, #FFFFFF, false);
    destAptInput = new TextInput(220, boxY + 100, boxWidth, boxHeight, #FFFFFF, false);
    oriStateInput = new TextInput(110, boxY + 200, boxWidth, boxHeight, #FFFFFF, false);
    destStateInput = new TextInput(220, boxY + 200, boxWidth, boxHeight, #FFFFFF, false);
    airlineInput = new TextInput(boxX, boxY + 100 + 100 + 100, boxWidth, boxHeight, #FFFFFF, false);
  }
  
  
  //Draw method of class FilterSystem
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
    pageInput.draw();
    destAptInput.draw();
    oriAptInput.draw();
    destStateInput.draw();
    oriStateInput.draw();
    airlineInput.draw();
    textAlign(LEFT, TOP);
    strokeWeight(6);
    line(width/4, 20, width/4, height-20);
    line(width/4*3, 20, width/4*3, height-20);
    strokeWeight(1);

    textFont(stdFont);
    int textPrY = 20; // Starting point of printing the flights - Y coordinate
  
    //counting the number of "pages" so all the fliets will fit in
    int nEntries = filteredList.size();
    int pages = nEntries/20 + 1;
  
    int[] pos = pageInput.getPos();
    int x = pos[0], y = pos[1];
    textAlign(RIGHT, TOP);
    stroke(0);
    text("Click to enter a page number\n between 1-" + pages, x - 20, y);
    textAlign(CENTER);
    text(pageNumber, x + (boxWidth / 2), y + 60);

    pos = oriAptInput.getPos();
    x = pos[0]; y = pos[1];

    //
    // AIRPORT FILTER
    textAlign(LEFT, TOP);
    fill(255);
    text("Airport Filter (IATA Code, e.g. JFK or LAX):", 10, y-20);
    
    textAlign(RIGHT, CENTER);
    fill(0);
    text("Origin", x-10, y + boxHeight / 2);
    fill(255);
    textAlign(CENTER, TOP);
    text(originAirportFilter, x + boxWidth / 2, y + boxHeight + 10);
    
    pos = destAptInput.getPos();
    x = pos[0]; y = pos[1];
    
    textAlign(RIGHT, CENTER);
    fill(0);
    text("Dest", x-10, y + boxHeight / 2);
    fill(255);
    textAlign(CENTER, TOP);
    text(destinationAirportFilter, x + boxWidth / 2, y + boxHeight + 10);
    
    //
    // STATE FILTER
    pos = oriStateInput.getPos();
    x = pos[0]; y = pos[1];
    textAlign(LEFT, TOP);
    fill(255);
    text("State Filter (USPS Code, e.g. NY, CA, or TX):", 10, y-20);
    
    textAlign(RIGHT, CENTER);
    fill(0);
    text("Origin", x-10, y + boxHeight / 2);
    fill(255);
    textAlign(CENTER, TOP);
    text(originStateFilter, x + boxWidth / 2, y + boxHeight + 10);
    
    pos = destStateInput.getPos();
    x = pos[0]; y = pos[1];
    textAlign(RIGHT, CENTER);
    fill(0);
    text("Dest", x-10, y + boxHeight / 2);
    fill(255);
    textAlign(CENTER, TOP);
    text(destinationStateFilter, x + boxWidth / 2, y + boxHeight + 10);
      
    textAlign(LEFT);
  
    text("Click to enter an airline", 50, 50+70 + 100 + 100);
    stroke(0);
    fill(255);
    if (!airlineFilter.equals("")) {
      text("Only showing airline: " + airlineFilter, 50, boxY + 100 + 100 + 100 + 35);
    }
  
  
    if (pageNumber >= 1 && pageNumber <= pages + 1) 
    {
      for (int i = (pageNumber - 1) * 20; i < (pageNumber - 1) * 20+ 20; i++)
      {
        if (i >= nEntries) break;
        FlightEntry data = filteredList.get(i);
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
    
    if (geoBtn.onWidget(mouseX, mouseY)) {
      currentScreen = ScreenId.Geo;
    }
    
    if (barGraphBtn.onWidget(mouseX, mouseY)) {
      currentScreen = ScreenId.BarGraph;
      screenInit();
    }
    
    if (otherGraphBtn.onWidget(mouseX, mouseY)) {
      currentScreen = ScreenId.OtherGraph;
    }
    
    pageInput.setActive(pageInput.onWidget(mouseX, mouseY)); // Set pageInput active if moused over.
    destAptInput.setActive(destAptInput.onWidget(mouseX, mouseY));
    oriAptInput.setActive(oriAptInput.onWidget(mouseX, mouseY));
    destStateInput.setActive(destAptInput.onWidget(mouseX, mouseY));
    oriStateInput.setActive(oriAptInput.onWidget(mouseX, mouseY));
    airlineInput.setActive(airlineInput.onWidget(mouseX, mouseY));
  }
  
  void keyPressed() 
  {
    if (pageInput.isActive()) {
      String pageInputContent = pageInput.keyPressed();
      if (pageInputContent != null) {
        pageNumber = int(pageInputContent);
      }
    }
    if (destAptInput.isActive()) {
      String destAptInputContent = destAptInput.keyPressed();
      if (destAptInputContent != null) {
        filteredList = new ArrayList(dataList); // Copy dataList to filteredList (We can filter this down in the Filter screen).
        destinationAirportFilter = destAptInputContent;
        if (destAptInputContent.equals("")) {
          filteredList = new ArrayList(dataList); // Copy dataList to filteredList (We can filter this down in the Filter screen).
          return;
        }
        filteredList.removeIf(entry -> !entry.destinationAirport.equals(destinationAirportFilter));
      }
    }
    if (oriAptInput.isActive()) {
      String oriAptInputContent = oriAptInput.keyPressed();
      if (oriAptInputContent != null) {
        originAirportFilter = oriAptInputContent;
        if (oriAptInputContent.equals("")) {
          filteredList = new ArrayList(dataList); // Copy dataList to filteredList (We can filter this down in the Filter screen).
          return;
        }
        filteredList.removeIf(entry -> !entry.originAirport.equals(originAirportFilter));
      }
    }
    
    if (airlineInput.isActive()) {
      String airlineContent = airlineInput.keyPressed();
      if (airlineContent != null) {
        airlineFilter = airlineContent;
        if (airlineContent.equals("")) {
          filteredList = new ArrayList(dataList); // Copy dataList to filteredList (We can filter this down in the Filter screen).
          return;
        }
        filteredList.removeIf(entry -> !entry.airline.equals(airlineContent));
      }
    }
  }
  
  
}
