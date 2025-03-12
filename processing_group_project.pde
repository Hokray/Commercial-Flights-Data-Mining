//MAIN METHOD

//goals for this week need to get a github up and learn how to use it 
//aswell as getting the program to read the data from a csv and sort that data into classes

Table table;
ArrayList<readingData> dataList = new ArrayList<>();


void setup() 
{
  size(20, 20); // Optional if you want a window

  // Load the CSV file 
  table = loadTable("flights_full.csv", "header");

  println(table.getRowCount() + " total number of rows in table");

  for (TableRow row : table.rows()) //not really sure what this means just copied it from the processig webpage
  {
    readingData dataProcessor = new readingData(row);
    dataProcessor.printData();
    dataList.add(dataProcessor);

  }
  
}
