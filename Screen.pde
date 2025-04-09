abstract class Screen //TEMPLATE FOR ALL THE SCREENS USED IN THE PROGRAM 
{
  ScreenId screenId;
  ArrayList<Widget> widgets;
  
  abstract void draw();
  
  abstract void mousePressed(); //forces all other screens to have DRAW and MOUSEPRESSED! (their own implementation!)
  
  void keyPressed() {} 
  
  void init() {}
  
  //Constructor for the abstract class Screen
  Screen(ScreenId screenId) 
  {
    this.screenId = screenId;
    this.widgets = new ArrayList<Widget>();
  }
  
  //this method add the widgets to an ArrayList of Widgets
  Widget addWidget(int x, int y, int width, int height, color widgetColor, String label) 
  {
    Widget widget = new Widget(x, y, width, height, widgetColor, label); 
    widgets.add(widget);
    return widget;
  }
  
  //this method add the widgets to an ArrayList of Widgets (method Overloading)
  Widget addWidget(int x, int y, int width, int height, color widgetColor, String label, int textSize) 
  {
    Widget widget = new Widget(x, y, width, height, widgetColor, label, textSize); 
    widgets.add(widget);
    return widget;
  }
  
  //this method draw the widgets in the current Screen
  void drawWidgets()
  {
    for (int i = 0; i < widgets.size(); i++)
    {
      Widget aWidget = (Widget) widgets.get(i);
      aWidget.draw();
    }
  }
  
  //this method return the current ScreenId
  ScreenId getId() 
  {
    return this.screenId;
  }
  
}
