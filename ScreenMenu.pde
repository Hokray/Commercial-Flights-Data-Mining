class ScreenMenu extends Screen //THIS CLASS CONTAINS THE SCREEN WHERE THE MENU IS!
{
  Widget graphBtn;
  Widget searchBtn;
  String title = "Our Information";
  
  
  //Constructor of class ScreenMenu
  ScreenMenu() 
  {
    super(ScreenId.Menu);
    graphBtn = addWidget(width/5, height/4, 300, 180, 255, "Graphs", 48);
    searchBtn = addWidget(width/7*4, height/4, 300, 180, 255, "Search", 48);
  }
  
  @Override
  void draw()
  {
    background(defaultColor);
    drawWidgets();
//    text(screenId.value(), 20, 30);
    text(title, width/4 - 150, height/2 + 100);
    strokeWeight(3);
    line(0, height/2 + 70, width, height/2 + 70);
    textSize(25);
    text("Group 12", width/4 - 250, height/2 + 155);
    textSize(21);
    text("Albert Kuba", width/4 - 250, height/2 + 185);
    text("Kevin Murphy", width/4 - 250, height/2 + 215);
    text("Ryan O'Dowd", width/4 - 250, height/2 + 245);
    text("Maria Tovtina", width/4 - 250, height/2 + 275);
    text("Hakan Okray", width/4 - 250, height/2 + 305);
    textSize(headFontSize);
  }
  
  @Override
  void mousePressed() 
  {
    if (graphBtn.onWidget(mouseX, mouseY)) 
    {
      currentScreen = ScreenId.GraphSelector;
    }
    if (searchBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Filter;
    }
  }
}
