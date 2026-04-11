##Convert columnss to factors## 
df[] <- lapply(df, as.factor)

##arules package##
library(arules)

#Convert to transactions
trans <- as(df, "transactions")

#support = 0.01 , confidence = 0.40
rules <- apriori(trans,parameter = list(supp = 0.01, conf = 0.40))

##disoverd rules##
inspect(head(rules,15))

##rules leads to late delivery##
late_rules<-subset(rules, rhs %in% "Late_Delivery=1")

##Sort late-delivery rules (highest conf)##
late_sorted<-sort(late_rules, by = "confidence", decreasing = TRUE)

##TOP5 late-delivery rules##
top5_late <- late_sorted[1:5]

##Display the Top 5 Late Delivery rules##
inspect(top5_late)

top5_df<-as(top5_late,"data.frame")
write.csv(top5_df,"top5_late_delivery_rules.csv",row.names = FALSE)