class ScreenOtherGraph extends Screen //when you enter here, it turns all buttons and text to gray, why?
{
  Widget backBtn;
  Widget filterBtn;
  Graph graph = new Graph();
  double[] angles = { 0, 0, 0, 0, 0, 0, 0, 0, 0 };
  String[] airlines = { "AA", "AS", "B6", "DL", "F9", "G4", "HA", "NK", "UA" };
  
  //Constructor of the screenOtherGraph
  ScreenOtherGraph() 
  {
    super(ScreenId.OtherGraph);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    filterBtn = addWidget(1150, 30+100, 100, 50, 255, "Filter");     
  }
  
  @Override
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
    textAlign(CENTER);
    text(("Frequency of flights by airline"), width/2, 50);
    pieChart(500, angles);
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
  
  //this method generates the PieChart
  void pieChart(float diameter, double[] angles) 
  {
    
    for (FlightEntry entry:filteredList) {
      for (int i = 0; i < 9; i++) {
        if (entry.airline.equalsIgnoreCase(airlines[i])) {
          angles[i]++;        
        }
      }
    }
    int subtotal = 0;
    for (int i = 0; i < angles.length; i++) {
      subtotal += angles[i];
    }
    for (int i = 0; i < angles.length; i++) {
      angles[i] = (angles[i]*360)/subtotal;
    }
    
    float lastAngle = 0;
    for (int i = 0; i < angles.length; i++) {
      colorMode(HSB, 360);
      color szin = color( i*(360/9), 250, 360);
      //float gray = map(i, 0, angles.length, 0, 255);
      key(szin, i);
      fill(szin);
      arc(width/2, height/2, diameter, diameter, lastAngle, lastAngle+radians((float)angles[i]));
      lastAngle += (float)radians((float)angles[i]);
      
    }
    fill(0, 360, 0);
  }
  
  //this method places the legend for the PieChart
  void key(color gray, int i) 
  {
    fill(gray);
    rect(100, 50+(i*70), 50, 50);
    text(airlines[i], 200, 80+(i*70));
  }
}
