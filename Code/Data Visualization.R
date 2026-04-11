library(ggplot2)

#1 (the overall spread and central tendency of the total delivery time)
ggplot(cleaned_data,aes(x=Delivery_Time_min))+
  geom_histogram(aes(fill=factor(Vehicle_Type)),binwidth = 5,color="blue",alpha=.2)+xlab("Delivery time (min)")+ylab("The Overall Spread and Central Tendency ")+
  ggtitle("1-The Overall Spread and Central Tendency of the total Delivery Time")


#2 (how delivery performance varies)
ggplot(cleaned_data,aes(x=factor(Vehicle_Type),y=Delivery_Time_min))+
  geom_boxplot()+xlab("vehicle type")+ylab("time (min)")+ggtitle("2-Delivery performance according to vehicle type")+
  geom_jitter(aes(color=factor(Vehicle_Type)))


#3
ggplot(cleaned_data1,aes(x=Delivery_Time_min))+
  geom_histogram(aes(fill=Delivery_Rating),color="black")+xlab("Delivery Time")+ylab("frequency")+ggtitle("3-Customer Rating")


#4 (the frequency and distribution of distance and preparation time)
ggplot(cleaned_data,aes(x=Distance_km))+
  geom_histogram(binwidth = 3,color="black",fill="blue",alpha=.1)+ylab("frequency")+xlab("Distance (km)")+ggtitle("4-the frequency and distribution of distance ")

#(preparation time)
ggplot(cleaned_data,aes(x=Preparation_Time_min))+
  geom_histogram(binwidth = 3,color="black",fill="red",alpha=.3)+
  xlab("preparation time (min)")+ylab("frequency")+ggtitle("4-the frequency and distribution of preparation time")

#5
ggplot(cleaned_data,aes(x=factor(Weather),y=Delivery_Time_min))+
  geom_boxplot(outlier.colour = "red",outlier.shape = 20,outlier.size = 5)+xlab("weather")+ylab("Delivery Time (min)")+ggtitle("5-unusual data points between weather and delivery time")+
  geom_jitter(color="gray")

#
ggplot(cleaned_data,aes(x=factor(Time_of_Day),y=Delivery_Time_min))+
  
  geom_boxplot(outlier.colour = "red",outlier.shape = 20,outlier.size = 5)+xlab("Time of Day")+ylab("Delivery Time (min)")+ggtitle("5-unusual data points between Time of Day and Delivery Time (min)")+
  geom_jitter(color="blue",alpha=.5)

#6

ggplot(cleaned_data,aes(x=Weather,fill = factor(Weather)))+geom_bar()+
  xlab("Weather Condition")+
  ylab("Number of Orders") +
  ggtitle("Number of Orders per Weather Condition")+
  theme_minimal()

#

ggplot(cleaned_data, aes(x = Traffic_Level, fill = Traffic_Level)) +
  geom_bar() +
  xlab("Traffic Level") +
  ylab("Number of Orders") +
  ggtitle("Number of Orders per Traffic Level") +
  theme_minimal()



#7 (relationship between distance and delivery time)
ggplot(cleaned_data,aes(x=Distance_km,y=Delivery_Time_min))+
  geom_point(size=1,aes(color=factor(Vehicle_Type)))+xlab("Distance Km")+ylab("Delivery Time")+ggtitle("7-relationship between distance and delivery time")+
  stat_smooth(se=F)


#8 (distributed the delivery time throughout the day)
ggplot(cleaned_data,aes(x=factor(Time_of_Day),y=Delivery_Time_min))+
  geom_boxplot()+
  geom_jitter(aes(color=factor(Time_of_Day)))+xlab("Time of Day")+ylab("Delivery Time (min)")+ggtitle("8-Distributed of Delivery Time throughout the Day")



##  زياده  
ggplot(cleaned_data,aes(x=factor(Traffic_Level),y=Delivery_Time_min))+
  geom_boxplot()+xlab("Traffic level")+ylab("delivery time (min)")+ggtitle("Delivery performance according to Traffic level")+
  geom_jitter(aes(color=factor(Traffic_Level)))


###
ggplot(cleaned_data,aes(x=factor(Weather),y=Delivery_Time_min))+
  geom_boxplot()+xlab("Weather")+ylab("delivery time (min)")+ggtitle("Delivery performance according to Weather")+
  geom_jitter(aes(color=factor(Weather)))



    
    