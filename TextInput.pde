class TextInput //Class TextInput (To be able to input text!)
{
  int x_pos;
  int y_pos;
  int width;
  int height;
  color bg_color;
  String content = "";
  boolean visible = true;
  boolean active = false;
  boolean isNumber;

  //Constructor of class TextInput
  TextInput(int x_pos, int y_pos, int width, int height, color bg_color, boolean isNumber)
  {
    this.x_pos = x_pos;
    this.y_pos = y_pos;
    this.width = width;
    this.height = height;
    this.bg_color = bg_color;
    this.isNumber = isNumber;
  }
  
  //Draw method for class TextInput
  void draw() 
  {
    if (!visible) return;
    fill(bg_color);
    rect(x_pos, y_pos, width, height);
    textFont(stdFont);
    textSize(stdFontSize);
    textAlign(LEFT, CENTER);
    fill(0);
    text(content, x_pos + 15, y_pos + this.height / 2 );
    
    if (isActive() && (frameCount % 60 < 30)) { // Cursor blinker every half second. Does not yet move with text.
      rect(x_pos + 2, y_pos + 2, 1, height - 4);
    }
  }
  
  //this method capture keypresses from the user keyboard
  String keyPressed() 
  {
    // Backspace removes the last character
    if (key == BACKSPACE && content.length() > 0)
    {
      content = content.substring(0, content.length() - 1); // Remove last character
    }
    // When Enter is pressed, store the input number
    else if (key == ENTER || key == RETURN) 
    {
      {
        String returnedContent = content + "";
        content = ""; // Clear the input field after storing the number
        setActive(false);
        return returnedContent; // Convert the string to an integer
      }
    }
    else if (isNumber) // Only allow numeric characters (0-9)
    {
      if (key >= '0' && key <= '9') 
      {
        content += key; // Add the character to the user input
      }
    }
    else
    {
      if (stdFont.getGlyph(key) != null)
        content += key;
    }
    return null;
  }
  
  //this method checks if the mouse is inside the widget(to be able to press it!)
  boolean onWidget(int mX, int mY) 
  {
    if (!visible) return false;
    if (mX>x_pos && mX < x_pos+width && mY >y_pos && mY <y_pos+height) 
    {
      return true;
    }
    else return false;
  }
  
  void setVisible(boolean a) {
    this.visible = a;
  }
  
  void setActive(boolean a) {
    this.active = a;
  }
  
  int[] getPos() {
    int[] array = {x_pos, y_pos};
    return array;
  }
  
  boolean isActive() {
    return this.active;
  }
  
  void toggleVisible() {
    setVisible(!visible);
  }
}
