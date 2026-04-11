library(readr)
df <- data.frame(read_csv("cleaned_data.csv"))
customer_data <- df %>%
  select(Distance_km, Delivery_Time_min, Speed_km.h)
scaled_data <- scale(customer_data)
set.seed(123)
k3 <- kmeans(scaled_data, centers = 3, nstart = 25)
df$cluster <- factor(k3$cluster)
df$cluster_label <- ifelse(df$cluster == 1, " Fast & Nearby",
                    ifelse(df$cluster == 2, " Slow & Distant"," Delayed / Low Speed"))
#cluster 1 ==> Fast & Nearby
#cluster 2 ==> Slow & Distant
#cluster 3 ==> Delayed / Low Speed

#visualization 
library(plotly)
plot_ly(df,
        x = ~Distance_km,
        y = ~Delivery_Time_min,
        z = ~Speed_km.h,
        color = ~cluster,
        colors = c("#1f77b4", "#ff7f0e", "#2ca02c")) %>%
  add_markers() %>%
  layout(scene = list(
    xaxis = list(title = "Distance (km)"),
    yaxis = list(title = "Delivery Time (min)"),
    zaxis = list(title = "Speed (km/h)")
  ))
write.csv(df, "Kmean.csv", row.names = FALSE, fileEncoding = "UTF-8")
