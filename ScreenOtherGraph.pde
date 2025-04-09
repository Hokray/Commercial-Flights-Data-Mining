class ScreenOtherGraph extends Screen //this class contains the screen of the PieChart
{
  Widget backBtn;
  Widget filterBtn;
  Graph graph = new Graph();
  double[] angles = new double[9];
  String[] airlines = { "AA", "AS", "B6", "DL", "F9", "G4", "HA", "NK", "UA" };

  //Constructor of class ScreenOtherGraph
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
    textAlign(CENTER);
    textSize(headFontSize);
    text(("Frequancy of flights by airline"), width/2+140, 70);
    fill(160);
    rect(60, 30, 320, 660, 15);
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
  
  //THIS METHOD WILL CREATE THE PIECHART
  void pieChart(float diameter, double[] angles)
  {
    textSize(stdFontSize);
    int[] values = { 0, 0, 0, 0, 0, 0, 0, 0, 0 };
    for (FlightEntry entry : filteredList) 
    {
      for (int i = 0; i < 9; i++) 
      {
        if (entry.airline.equalsIgnoreCase(airlines[i])) 
        {
          values[i]++;
        }
      }
    }
    int subtotal = 0;
    for (int i = 0; i < angles.length; i++) {
      subtotal += values[i];
      angles[i] = values[i];
    }
    for (int i = 0; i < angles.length; i++) {
      angles[i] = (angles[i]*360)/subtotal;
    }

    float lastAngle = 0;
    for (int i = 0; i < angles.length; i++) {
      colorMode(HSB, 360);
      color szin = color( i*(360/9), 250, 360);
      //float gray = map(i, 0, angles.length, 0, 255);
      key(szin, i, values);
      fill(szin);
      arc(width/2+140, height/2+40, diameter, diameter, lastAngle, lastAngle+radians((float)angles[i]), PIE);
      lastAngle += (float)radians((float)angles[i]);
      colorMode(RGB, 255);
    }
  }
  
  //This method will develop the legend of the PieChart
  void key(color gray, int i, int[] values) 
  {
    fill(gray);
    rect(100, 50+(i*70), 50, 50);
    text(airlines[i] + " ( " + values[i] + " ) flights", 260, 80+(i*70));
  }
}
