class Graphs 
{
  HashMap<String, Integer> destinationFrequencies = new HashMap();
  Map<String, Integer> sortedDestinationFrequencies;
  
  
  //default Constructor of class Graphs
  Graphs()
  {
    this.sortedDestinationFrequencies = sortByValue(destinationFrequencies);
  }
  
  //Overload contructor (to filter graphs!) do we need to overload the constructor or make different methods?
  Graphs(HashMap<String,Integer> Variable, String filter) 
  {
 //   this.sortedDestinationFrequencies = filteredGraph(Variable, filter);
  }
  
  //this method load the Data for the Graph (mainBarChart-DEST/Frequencies)
  void loadGraphDataMainBarChart(ArrayList<readingData> dataList) 
  {
        for (readingData dataProcessor : dataList) 
        {
            String destination = dataProcessor.destinationAirport;
            Integer freq = destinationFrequencies.get(destination);
            if (freq == null) 
            {
              freq = 0;
            }
            freq++;
            destinationFrequencies.put(destination, freq);
        }
        sortedDestinationFrequencies = sortByValue(destinationFrequencies);
    }
    
  //this method load the data for the Filtered Bar Chart(FILTERED BY: first half of month/ final half of month)
  void loadGraphDataFiltered(ArrayList<readingData> dataList, boolean firstHalf)  
  {
        for (readingData dataProcessor : dataList) 
        {
            String date = dataProcessor.date;
            String strDate = date.split("/")[1];
            int day = Integer.parseInt(strDate);
            
            if (firstHalf && day > 15) break; 
          //  if (!firstHalf && day > 31) break;
            
            
            if (!firstHalf && day <= 15) continue;
              String destination = dataProcessor.destinationAirport;
              Integer freq = destinationFrequencies.get(destination);
              if (freq == null) 
              {
                freq = 0;
              }
              freq++;
              destinationFrequencies.put(destination, freq);
        }
        sortedDestinationFrequencies = sortByValue(destinationFrequencies);
    }
  
  
  //this method is the one responsible of creating the Hashmap of key-values pairs in decreasing order! (keys are the airport names and values are integers refering to the frequency!)
  HashMap<String, Integer> sortByValue(HashMap<String, Integer> hm) 
  {
        // Create a list from elements of HashMap
        List<Map.Entry<String, Integer> > list = new LinkedList<Map.Entry<String, Integer> >(hm.entrySet());

        // Sort the list
        Collections.sort(list, new Comparator<Map.Entry<String, Integer> >() 
        {
            public int compare(Map.Entry<String, Integer> o1, Map.Entry<String, Integer> o2) 
            {
                return (o2.getValue()).compareTo(o1.getValue());
            }
        });
        
        // put data from sorted list to hashmap 
        HashMap<String, Integer> temp = new LinkedHashMap<String, Integer>();
        for (Map.Entry<String, Integer> aa : list) 
        {
            temp.put(aa.getKey(), aa.getValue());
        }
        return temp;
  }
  
  
  
  
//  HashMap<String, Integer> filteredGraph(HashMap<String, Integer> hm, String filter) 
  {
    
    
    
    
    
  }
  
  
  void draw()
  {
    
    
    
    
    
    
  }
    
    
  
  
  
  
  
  
  
  
  
  
  
  
  
}
