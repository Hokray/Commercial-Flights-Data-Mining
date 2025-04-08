class Widget //this class contain the fields to create a widget
{
  int x_pos;
  int y_pos;
  int width;
  int height;
  int textSize;
  color bg_color;
  String label;
  boolean active = true;

  //Constructor of class Widget
  Widget(int x_pos, int y_pos, int width, int height, color bg_color, String label)
  {
    this.x_pos = x_pos;
    this.y_pos = y_pos;
    this.width = width;
    this.height = height;
    this.bg_color = bg_color;
    this.label = label;
    textSize = 20;
  }
  
  Widget(int x_pos, int y_pos, int width, int height, color bg_color, String label, int textSize)
  {
    this.x_pos = x_pos;
    this.y_pos = y_pos;
    this.width = width;
    this.height = height;
    this.bg_color = bg_color;
    this.label = label;
    this.textSize = textSize;
  }
  
  //Draw method for class Widget
  void draw() 
  {
    if (!active) return;
    fill(bg_color);
    rect(x_pos, y_pos, width, height, 10);
    textFont(widgetFont);
    textSize(textSize);
    fill (0);
    textAlign(CENTER, CENTER);
    text(label, x_pos + width/2, y_pos + height/2);
  }
  
  //this method checks if the mouse is inside the widget(to be able to press it!)
  boolean onWidget(int mX, int mY) 
  {
    if (!active) return false;
    if (mX>x_pos && mX < x_pos+width && mY >y_pos && mY <y_pos+height) 
    {
      return true;
    }
    else return false;
  }
  
  void setActive(boolean a) {
    this.active = a;
  }
  
  void disable() {
    setActive(false);
  }
  
  void enable() {
    setActive(true);
  }
  
  void toggle() {
    setActive(!active);
  }
}
