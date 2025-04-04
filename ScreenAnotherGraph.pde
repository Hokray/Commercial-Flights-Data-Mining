class ScreenAnotherGraph extends Screen
{
  Widget backBtn;
  Widget firstButton;
  Widget SecondButton;
  
  
  
  //Constructor of class ScreenAnotherGraph
  ScreenAnotherGraph()
  { 
    super(ScreenId.AnotherGraph);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    //firstButton = addWidget(200, 600, 300, 100, 255, "a day to a day"); we dont really need to add more buttons (cause we are filtering in the other screen!)
  }
  
  
  
  @Override
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    
    
   
  }
  
  @Override
  void mousePressed()
  {
    
    
    
  }
    
  
 
  
}
  
