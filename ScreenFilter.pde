class ScreenFilter extends Screen
{
  Widget backBtn;
  Widget geoBtn;
  int pages = 0;    //Pages to show the informatiton
  int boxX = 220;
  int boxY = 50;
  int boxWidth = 50;
  int boxHeight = 40;
  
  int pageNumber = 0;  // Variable to store the final number entered by the user
  String departureAirportFilter = "";
  
  TextInput pageInput;
  TextInput depAptInput;
  
  //Constructor of class FilterSystem
  ScreenFilter()
  {
    super(ScreenId.Filter);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    geoBtn = addWidget(1150, 30+100, 100, 50, 255, "Geo");
    pageInput = new TextInput(boxX, boxY, boxWidth, boxHeight, #FFFFFF, true);
    depAptInput = new TextInput(boxX, boxY + 150, boxWidth, boxHeight, #FFFFFF, false);
  }
  
  
  //Draw method of class FilterSystem
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
    strokeWeight(6);
    line(width/4, 20, width/4, height-20);
    line(width/4*3, 20, width/4*3, height-20);
    strokeWeight(4);

    textFont(stdFont);
    int textPrY = 20; // Starting point of printing the flights - Y coordinate
  
    //counting the number of "pages" so all the fliets will fit in
    int pages = int(cntNumFl/20);
  
    text("Click to enter a page number ", 120, 50);
    text("between 1 - " + pages, 90, 70);
    stroke(0);
    fill(255);
    pageInput.draw();
    
    fill(255);
    text("Number entered: " + pageNumber, 95, boxY + 27 + 35 + 3);
    
    text("Click to enter a departure airport code", 150, 50+70 + 60);
    stroke(0);
    fill(255);
    depAptInput.draw();
    
    if (!departureAirportFilter.equals("")) {
      text("Only showing departing from: " + departureAirportFilter, 140, boxY + 100 + 27 + 35 + 50);
    }
  
  
    if (pageNumber >= 1 && pageNumber <= pages) 
    {
      for (int i = (pageNumber - 1) * 20; i < (pageNumber - 1) * 20+ 20; i++)
      {
        FlightEntry data = dataList.get(i);
        text(i+1 +")  "+ data.airline + " " + data.flNumber + ". Departing " + data.departureState + " and arriving at " + data.arrivalState, width/2, textPrY);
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
    
    pageInput.setActive(pageInput.onWidget(mouseX, mouseY)); // Set pageInput active if moused over.
    depAptInput.setActive(depAptInput.onWidget(mouseX, mouseY));
  }
  
  void keyPressed() 
  {
    if (pageInput.isActive()) {
      String pageInputContent = pageInput.keyPressed();
      if (pageInputContent != null) {
        pageNumber = int(pageInputContent);
      }
    }
    if (depAptInput.isActive()) {
      String depAptInputContent = depAptInput.keyPressed();
      if (depAptInputContent != null) {
        departureAirportFilter = depAptInputContent;
      }
    }
  }
  
  
}
