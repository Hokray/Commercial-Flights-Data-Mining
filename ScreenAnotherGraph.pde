class ScreenAnotherGraph extends Screen
{
  Widget backBtn;
  Widget filterBtn;
  int[] numOfFlightsPerDay = new int[31];  //0 to 30 (each entry of the array is the num of flights per day)
  float margin = 60;
  boolean dataProcessed = false;
  
  
  
  //Constructor of class ScreenAnotherGraph
  ScreenAnotherGraph()
  { 
    super(ScreenId.AnotherGraph);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    filterBtn = addWidget(1150, 30+100, 100, 50, 255, "Filter");  
  }
  
  
  
  @Override
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    drawAxes();
    
    //if (!dataProcessed)
    //{
      calculateFlights(filteredList); // WE FILTER THE LIST
      //dataProcessed = true;
    //}
    makeLineGraph();  
  }
  
  @Override
  void mousePressed()
  {
     if (backBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.GraphSelector;
    }
    if (filterBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Filter;
    }  
    
  }
  
  //this method will modify the numOfFightsPerDay array by counting the num of flights per day.
  void calculateFlights(ArrayList<FlightEntry> list)
  {
    for (FlightEntry flight: list)
    {
      String date = flight.date;
      String strDate = date.split("/")[1];
      int day = Integer.parseInt(strDate); //current day
     numOfFlightsPerDay[day - 1] += 1;  
     if (numOfFlightsPerDay[30] == 18862)
     {
        break;
     }
       
   }

  }
  
  
  int days = numOfFlightsPerDay.length; 
 
  //this method will make the LineGraph
  void makeLineGraph()
  {
    for (int i = 0; i < numOfFlightsPerDay.length; i++) 
    {
      println("Day " + (i + 1) + ": " + numOfFlightsPerDay[i]);
    }
   // stroke(0, 0, 255);
    strokeWeight(2);
    noFill();
  
    beginShape();
    for (int i = 0; i < days; i++) //REVISE THIS (this produce the line and dots!!)
    {
      float x = map(i, 0, days - 1, margin, width - margin);
      float y = map(numOfFlightsPerDay[i], 0, 30000, height - margin, margin);
      vertex(x, y);
      ellipse(x, y, 5, 5); // Draw points on the graph
    }
    endShape();     
  }
   
  
  
  //this method draw the Axes (X = days, Y = amount of flights)
  void drawAxes() 
  {
  stroke(0);
  line(margin, height - margin, margin, margin); // Y-axis
  line(margin, height - margin, width - margin, height - margin); // X-axis
  
  fill(0);
  textAlign(CENTER);
  
  // Labels for X-axis (Days)
  for (int i = 0; i < days; i++)
    {
      float x = map(i, 0, days - 1, margin, width - margin);
      text(i + 1, x, height - margin + 15); // Day labels
      //text("M", x, height - margin + 30);
    }
    // Labels for Y-axis (Flights) THIS NEED TO BE BIGGER, (MORE THAN 30)
    for (int i = 0; i <= 30000; i += 5000) 
    { 
      float y = map(i, 0, 30000, height - margin, margin);
      if (i != 0)
      {       
        text(i, margin - 30, y + 10);
      }
    }
    textSize(headFontSize);
    text("Amount Of Flights Per Day", width/2 , 50);
    textSize(stdFontSize);
    
     for (int i = 0,  j = 0; j < 31; i++, j++)
    {
      float x = map(j, 0, days - 1, margin, width - margin);
      textSize(13);
     if (i > 6)
     {
       i = 0;
     }
     switch (i) 
     { 
        case 0:
          text("Mon", x, height - margin + 30);
          break;
        case 1:
          text("Tue", x, height - margin + 30);
          break;
        case 2:
          text("Wed", x, height - margin + 30);
          break;
        case 3:
          text("Thu", x, height - margin + 30);
          break;
        case 4:
          text("Fri", x, height - margin + 30);
          break;
        case 5:
          text("Sat", x, height - margin + 30);
          break;
        case 6:
          text("Sun", x, height - margin + 30);
          break;
      }
      
   }
   textSize(stdFontSize);
  }
  
}
