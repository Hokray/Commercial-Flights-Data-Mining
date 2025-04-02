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
  
  int entriesPerPage = 15;
  
  String destinationAirportFilter = "";
  String originAirportFilter = "";
  String destinationStateFilter = "";
  String originStateFilter = "";
  String airlineFilter = "";
  String flNoFilter = "";
  
  TextInput pageInput;
  
  TextInput airlineInput;
  TextInput flNoInput;
  
  TextInput destAptInput;
  TextInput oriAptInput;
  
  TextInput destStateInput;
  TextInput oriStateInput;
   
  //Constructor of class FilterSystem
  ScreenFilter()
  {
    super(ScreenId.Filter);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    geoBtn = addWidget(1150, 30+100, 100, 50, 255, "Geo");
    barGraphBtn = addWidget(1150, 30+200, 100, 50, 255, "Bar Graph");
    otherGraphBtn = addWidget(1150, 30+300, 100, 50, 255, "Other Graph");
    
    pageInput = new TextInput(boxX, boxY, boxWidth, boxHeight, #FFFFFF, true);
    
    airlineInput = new TextInput(110, boxY + 100, boxWidth, boxHeight, #FFFFFF, false);
    flNoInput = new TextInput(220, boxY + 100, boxWidth, boxHeight, #FFFFFF, true);
    
    oriAptInput = new TextInput(110, boxY + 200, boxWidth, boxHeight, #FFFFFF, false);
    destAptInput = new TextInput(220, boxY + 200, boxWidth, boxHeight, #FFFFFF, false);
    
    oriStateInput = new TextInput(110, boxY + 300, boxWidth, boxHeight, #FFFFFF, false);
    destStateInput = new TextInput(220, boxY + 300, boxWidth, boxHeight, #FFFFFF, false);
    
  }
  
  int[] milToHrs (int mil) {
      int hours = mil / 100;
      int mins = mil - (hours * 100);
      int[] array = {hours, mins};
      return array;
    }
  
  String formatHrs(int[] hrs) {
    return String.format("%02d:%02d", hrs[0], hrs[1]);
  }
  
  String formatHrs(int mil) {
    int[] hrs = milToHrs(mil);
    return String.format("%02d:%02d", hrs[0], hrs[1]);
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
    flNoInput.draw();
    textAlign(LEFT, TOP);
    strokeWeight(6);
    line(width/4, 20, width/4, height-20);
    line(width/4*3, 20, width/4*3, height-20);
    strokeWeight(1);

    textFont(stdFont);
    textSize(stdFontSize);
    int textPrY = 20; // Starting point of printing the flights - Y coordinate
  
    //counting the number of "pages" so all the fliets will fit in
    int nEntries = filteredList.size();
    pages = nEntries/entriesPerPage + 1;
  
    int[] pos = pageInput.getPos();
    int x = pos[0], y = pos[1];
    textAlign(RIGHT, TOP);
    stroke(0);
    text("Click to enter a page number\n between 1-" + pages, x - 20, y);
    textAlign(CENTER);
    text(pageNumber, x + (boxWidth / 2), y + 60);


    //
    // CARRIER FILTER
    pos = airlineInput.getPos();
    x = pos[0]; y = pos[1];
    textAlign(LEFT, TOP);
    fill(255);
    text("Carrier Filter (Airline e.g. DL (Delta)):", 10, y-20);
    
    textAlign(RIGHT, CENTER);
    fill(0);
    text("Airline", x-10, y + boxHeight / 2);
    fill(255);
    textAlign(CENTER, TOP);
    text(airlineFilter, x + boxWidth / 2, y + boxHeight + 10);
    
    pos = flNoInput.getPos();
    x = pos[0]; y = pos[1];
    
    textAlign(RIGHT, CENTER);
    fill(0);
    text("Fl. No.", x-10, y + boxHeight / 2);
    fill(255);
    textAlign(CENTER, TOP);
    text(flNoFilter, x + boxWidth / 2, y + boxHeight + 10);
  
    //
    // AIRPORT FILTER
    pos = oriAptInput.getPos();
    x = pos[0]; y = pos[1];
    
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
      


    textAlign(LEFT, TOP);
    fill(0);
    
    textPrY -= 46;

    for (int i = (pageNumber - 1) * entriesPerPage; i < (pageNumber - 1) * entriesPerPage+ entriesPerPage; i++)
    {
      textPrY += 46;
      if (i >= nEntries) break;
      FlightEntry data = filteredList.get(i);
      fill(0);
      textAlign(LEFT, TOP);
      x = 350; y = textPrY;
      text(i+1 +")", x, y);
      x += 55;
      text(data.airline + data.flNumber, x, y);
      text("[ " + data.originAirport + "]", x+55, y);
      String depSt = data.departureState;
      if (textWidth(depSt) > 150) {
        while (textWidth(depSt) > 150)
          depSt = depSt.substring(0, depSt.length() - 1);
        depSt = depSt.substring(0, depSt.length() - 3) + "...";
      }
      text(depSt, x+100, y);
      
      int x1 = x + 115 + (int) textWidth(depSt);
      int x2 = x + 270;
      int targetWidth = x2 - x1;
      String dashes = "-";
      while (textWidth(dashes) < targetWidth)
        dashes += "-";
      dashes += ">";
      textAlign(RIGHT, TOP);
      text(dashes, x2+10, y);
      textAlign(LEFT, TOP);
      
      text("[ " + data.destinationAirport + "]", x+290, y);
      String arrSt = data.arrivalState;
      if (textWidth(arrSt) > 150) {
        while (textWidth(arrSt) > 150)
          arrSt = arrSt.substring(0, arrSt.length() - 1);
        arrSt = arrSt.substring(0, arrSt.length() - 3) + "...";
      }
      text(arrSt, x+335, y);
      
      
      x = 350;
      y += 20;
      fill(255);

      x += 55;
      text(formatHrs(data.plannedDepTime), x+55, y);
      text(formatHrs(data.plannedArrTime), x+290, y);
      
      if (data.cancelled == 1) {
        fill(255, 0, 0);
        text("[[[Cancelled]]]", x + 95, y);
        text("[[[Cancelled]]]", x + 290 + 40, y);
        continue;
      }
      
      x += 55;
      int depDiff = data.depTime - data.plannedDepTime;
      String sign = depDiff < 0 ? "-" : "+";
      text(formatHrs(data.plannedDepTime), x, y);
      if (sign == "-" || depDiff == 0)
        fill(224, 255, 224);
      else
        fill(255, 224, 224);
      text("[" + sign + abs(depDiff) + "mins]", x+40, y);
      fill(255);
      text(formatHrs(data.depTime), x+120, y);
      
      x += 235;
      int arrDiff = data.arrTime - data.plannedArrTime;
      sign = arrDiff < 0 ? "-" : "+";
      text(formatHrs(data.plannedArrTime), x, y);
      if (sign == "-" || arrDiff == 0)
        fill(224, 255, 224);
      else
        fill(255, 224, 224);
      text("[" + sign + abs(arrDiff) + "mins]", x+40, y);
      fill(255);
      text(formatHrs(data.arrTime), x+120, y);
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
    destStateInput.setActive(destStateInput.onWidget(mouseX, mouseY));
    oriStateInput.setActive(oriStateInput.onWidget(mouseX, mouseY));
    airlineInput.setActive(airlineInput.onWidget(mouseX, mouseY));
    flNoInput.setActive(flNoInput.onWidget(mouseX, mouseY));
  }
  
  void applyFilters()
  {
    filteredList = new ArrayList(dataList); // Copy dataList to filteredList (We can filter this down in the Filter screen).
    
    if (!originAirportFilter.equals(""))
      filteredList.removeIf(entry -> !entry.originAirport.equals(originAirportFilter));
    if (!destinationAirportFilter.equals(""))
      filteredList.removeIf(entry -> !entry.destinationAirport.equals(destinationAirportFilter));
      
    if (!originStateFilter.equals(""))
      filteredList.removeIf(entry -> !entry.originStateABR.equals(originStateFilter));
    if (!destinationStateFilter.equals(""))
      filteredList.removeIf(entry -> !entry.destStateABR.equals(destinationStateFilter));
      
    if (!airlineFilter.equals(""))
      filteredList.removeIf(entry -> !entry.airline.equals(airlineFilter));
    if (!flNoFilter.equals(""))
      filteredList.removeIf(entry -> !entry.flNumber.equals(flNoFilter));
  }
    
  void keyPressed() 
  {
    if (pageInput.isActive()) {
      String pageInputContent = pageInput.keyPressed();
      if (pageInputContent != null) {
        pageNumber = max(min(int(pageInputContent), pages), 1);
      }
    }
    if (keyCode == DOWN)
      pageNumber = min(pageNumber+1, pages);
    if (keyCode == UP)
      pageNumber = max(pageNumber-1, 1);

    if (oriAptInput.isActive()) {
      String oriAptInputContent = oriAptInput.keyPressed();
      if (oriAptInputContent != null) {
        originAirportFilter = oriAptInputContent.toUpperCase();
        applyFilters();
      }
    }
    if (destAptInput.isActive()) {
      String destAptInputContent = destAptInput.keyPressed(); 
      if (destAptInputContent != null) {
        destinationAirportFilter = destAptInputContent.toUpperCase();
        applyFilters();
      }
    }
    if (oriStateInput.isActive()) {
      String oriStateInputContent = oriStateInput.keyPressed(); 
      if (oriStateInputContent != null) {
        originStateFilter = oriStateInputContent.toUpperCase();
        applyFilters();
      }
    }
    if (destStateInput.isActive()) {
      String destStateInputContent = destStateInput.keyPressed(); 
      if (destStateInputContent != null) {
        destinationStateFilter = destStateInputContent.toUpperCase();
        applyFilters();
      }
    }
    if (airlineInput.isActive()) {
      String airlineContent = airlineInput.keyPressed();
      if (airlineContent != null) {
        airlineFilter = airlineContent.toUpperCase();
        applyFilters();
      }
    }
    if (flNoInput.isActive()) {
      String content = flNoInput.keyPressed();
      if (content != null) {
        flNoFilter = content;
        applyFilters();
      }
    }
  }
  
  
}
