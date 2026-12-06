


caret; rpart.plot()

flowers <- datasets::iris
head(flowers)

# 6x5
# Sepal.Length Sepal.Width Petal.Length
1          5.1         3.5          1.4
2          4.9         3.0          1.4
3          4.7         3.2          1.3
4          4.6         3.1          1.5
5          5.0         3.6          1.4
6          5.4         3.9          1.7
#  Petal.Width Species
1         0.2  setosa
2         0.2  setosa
3         0.2  setosa
4         0.2  setosa
5         0.2  setosa
6         0.4  setosa
Petal.Width Species
dim(flowers)
#
R version 4.6.1 (2026-06-24 ucrt) -- "Happy Hop"
Copyright (C) 2026 The R Foundation for Statistical Computing
Platform: x86_64-w64-mingw32/x64

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

[Workspace loaded from ~/.RData]

> library(randomForest)
Error in library(randomForest) : 
  there is no package called ‘randomForest’

> library(caret)
Error in library(caret) : there is no package called ‘caret’

> library(caret)
Error in library(caret) : there is no package called ‘caret’

> caret; rpart.plot()
Error: object 'caret' not found

> 
  > 
  > 
  > 
  > caret; rpart.plot()
Error: object 'caret' not found

> caret; rpart.plot()
Error: object 'caret' not found

> flowers <- datasets::iris
> flowers
Sepal.Length Sepal.Width Petal.Length Petal.Width    Species
1            5.1         3.5          1.4         0.2     setosa
2            4.9         3.0          1.4         0.2     setosa
3            4.7         3.2          1.3         0.2     setosa
4            4.6         3.1          1.5         0.2     setosa
5            5.0         3.6          1.4         0.2     setosa
6            5.4         3.9          1.7         0.4     setosa
7            4.6         3.4          1.4         0.3     setosa
8            5.0         3.4          1.5         0.2     setosa
9            4.4         2.9          1.4         0.2     setosa
10           4.9         3.1          1.5         0.1     setosa
11           5.4         3.7          1.5         0.2     setosa
12           4.8         3.4          1.6         0.2     setosa
13           4.8         3.0          1.4         0.1     setosa
14           4.3         3.0          1.1         0.1     setosa
15           5.8         4.0          1.2         0.2     setosa
16           5.7         4.4          1.5         0.4     setosa
17           5.4         3.9          1.3         0.4     setosa
18           5.1         3.5          1.4         0.3     setosa
19           5.7         3.8          1.7         0.3     setosa
20           5.1         3.8          1.5         0.3     setosa
21           5.4         3.4          1.7         0.2     setosa
22           5.1         3.7          1.5         0.4     setosa
23           4.6         3.6          1.0         0.2     setosa
24           5.1         3.3          1.7         0.5     setosa
25           4.8         3.4          1.9         0.2     setosa
26           5.0         3.0          1.6         0.2     setosa
27           5.0         3.4          1.6         0.4     setosa
28           5.2         3.5          1.5         0.2     setosa
29           5.2         3.4          1.4         0.2     setosa
30           4.7         3.2          1.6         0.2     setosa
31           4.8         3.1          1.6         0.2     setosa
32           5.4         3.4          1.5         0.4     setosa
33           5.2         4.1          1.5         0.1     setosa
34           5.5         4.2          1.4         0.2     setosa
35           4.9         3.1          1.5         0.2     setosa
36           5.0         3.2          1.2         0.2     setosa
37           5.5         3.5          1.3         0.2     setosa
38           4.9         3.6          1.4         0.1     setosa
39           4.4         3.0          1.3         0.2     setosa
40           5.1         3.4          1.5         0.2     setosa
41           5.0         3.5          1.3         0.3     setosa
42           4.5         2.3          1.3         0.3     setosa
43           4.4         3.2          1.3         0.2     setosa
44           5.0         3.5          1.6         0.6     setosa
45           5.1         3.8          1.9         0.4     setosa
46           4.8         3.0          1.4         0.3     setosa
47           5.1         3.8          1.6         0.2     setosa
48           4.6         3.2          1.4         0.2     setosa
49           5.3         3.7          1.5         0.2     setosa
50           5.0         3.3          1.4         0.2     setosa
51           7.0         3.2          4.7         1.4 versicolor
52           6.4         3.2          4.5         1.5 versicolor
53           6.9         3.1          4.9         1.5 versicolor
54           5.5         2.3          4.0         1.3 versicolor
55           6.5         2.8          4.6         1.5 versicolor
56           5.7         2.8          4.5         1.3 versicolor
57           6.3         3.3          4.7         1.6 versicolor
58           4.9         2.4          3.3         1.0 versicolor
59           6.6         2.9          4.6         1.3 versicolor
60           5.2         2.7          3.9         1.4 versicolor
61           5.0         2.0          3.5         1.0 versicolor
62           5.9         3.0          4.2         1.5 versicolor
63           6.0         2.2          4.0         1.0 versicolor
64           6.1         2.9          4.7         1.4 versicolor
65           5.6         2.9          3.6         1.3 versicolor
66           6.7         3.1          4.4         1.4 versicolor
67           5.6         3.0          4.5         1.5 versicolor
68           5.8         2.7          4.1         1.0 versicolor
69           6.2         2.2          4.5         1.5 versicolor
70           5.6         2.5          3.9         1.1 versicolor
71           5.9         3.2          4.8         1.8 versicolor
72           6.1         2.8          4.0         1.3 versicolor
73           6.3         2.5          4.9         1.5 versicolor
74           6.1         2.8          4.7         1.2 versicolor
75           6.4         2.9          4.3         1.3 versicolor
76           6.6         3.0          4.4         1.4 versicolor
77           6.8         2.8          4.8         1.4 versicolor
78           6.7         3.0          5.0         1.7 versicolor
79           6.0         2.9          4.5         1.5 versicolor
80           5.7         2.6          3.5         1.0 versicolor
81           5.5         2.4          3.8         1.1 versicolor
82           5.5         2.4          3.7         1.0 versicolor
83           5.8         2.7          3.9         1.2 versicolor
84           6.0         2.7          5.1         1.6 versicolor
85           5.4         3.0          4.5         1.5 versicolor
86           6.0         3.4          4.5         1.6 versicolor
87           6.7         3.1          4.7         1.5 versicolor
88           6.3         2.3          4.4         1.3 versicolor
89           5.6         3.0          4.1         1.3 versicolor
90           5.5         2.5          4.0         1.3 versicolor
91           5.5         2.6          4.4         1.2 versicolor
92           6.1         3.0          4.6         1.4 versicolor
93           5.8         2.6          4.0         1.2 versicolor
94           5.0         2.3          3.3         1.0 versicolor
95           5.6         2.7          4.2         1.3 versicolor
96           5.7         3.0          4.2         1.2 versicolor
97           5.7         2.9          4.2         1.3 versicolor
98           6.2         2.9          4.3         1.3 versicolor
99           5.1         2.5          3.0         1.1 versicolor
100          5.7         2.8          4.1         1.3 versicolor
101          6.3         3.3          6.0         2.5  virginica
102          5.8         2.7          5.1         1.9  virginica
103          7.1         3.0          5.9         2.1  virginica
104          6.3         2.9          5.6         1.8  virginica
105          6.5         3.0          5.8         2.2  virginica
106          7.6         3.0          6.6         2.1  virginica
107          4.9         2.5          4.5         1.7  virginica
108          7.3         2.9          6.3         1.8  virginica
109          6.7         2.5          5.8         1.8  virginica
110          7.2         3.6          6.1         2.5  virginica
111          6.5         3.2          5.1         2.0  virginica
112          6.4         2.7          5.3         1.9  virginica
113          6.8         3.0          5.5         2.1  virginica
114          5.7         2.5          5.0         2.0  virginica
115          5.8         2.8          5.1         2.4  virginica
116          6.4         3.2          5.3         2.3  virginica
117          6.5         3.0          5.5         1.8  virginica
118          7.7         3.8          6.7         2.2  virginica
119          7.7         2.6          6.9         2.3  virginica
120          6.0         2.2          5.0         1.5  virginica
121          6.9         3.2          5.7         2.3  virginica
122          5.6         2.8          4.9         2.0  virginica
123          7.7         2.8          6.7         2.0  virginica
124          6.3         2.7          4.9         1.8  virginica
125          6.7         3.3          5.7         2.1  virginica
126          7.2         3.2          6.0         1.8  virginica
127          6.2         2.8          4.8         1.8  virginica
128          6.1         3.0          4.9         1.8  virginica
129          6.4         2.8          5.6         2.1  virginica
130          7.2         3.0          5.8         1.6  virginica
131          7.4         2.8          6.1         1.9  virginica
132          7.9         3.8          6.4         2.0  virginica
133          6.4         2.8          5.6         2.2  virginica
134          6.3         2.8          5.1         1.5  virginica
135          6.1         2.6          5.6         1.4  virginica
136          7.7         3.0          6.1         2.3  virginica
137          6.3         3.4          5.6         2.4  virginica
138          6.4         3.1          5.5         1.8  virginica
139          6.0         3.0          4.8         1.8  virginica
140          6.9         3.1          5.4         2.1  virginica
141          6.7         3.1          5.6         2.4  virginica
142          6.9         3.1          5.1         2.3  virginica
143          5.8         2.7          5.1         1.9  virginica
144          6.8         3.2          5.9         2.3  virginica
145          6.7         3.3          5.7         2.5  virginica
146          6.7         3.0          5.2         2.3  virginica
147          6.3         2.5          5.0         1.9  virginica
148          6.5         3.0          5.2         2.0  virginica
149          6.2         3.4          5.4         2.3  virginica
150          5.9         3.0          5.1         1.8  virginica
> head(flowers)
Sepal.Length Sepal.Width Petal.Length
1          5.1         3.5          1.4
2          4.9         3.0          1.4
3          4.7         3.2          1.3
4          4.6         3.1          1.5
5          5.0         3.6          1.4
6          5.4         3.9          1.7
Petal.Width Species
1         0.2  setosa
2         0.2  setosa
3         0.2  setosa
4         0.2  setosa
5         0.2  setosa
6         0.4  setosa
> table(flowers$Species)

setosa versicolor  virginica 
50         50         50 
> dim(flowers)
[1] 150   5

#1x3 setosa = 50 versicolor = 50 viginica= 50 

#B
library(caret)

flowers <- datasets::iris

set.seed(1400)
train_rows <- createDataPartition(
  flowers$Species, p = 0.80, list = FALSE
)

train_data <- flowers[train_rows, ]
test_data <- flowers[-train_rows, ]

data.frame(
  training_rows = nrow(train_data),
  test_rows = nrow(test_data)
)

#setosa versicolor  virginica 
10         10         10 
table(train_data$Species)
# setosa versicolor  virginica 
40         40         40 
table(test_data$Species)

#setosa versicolor  virginica 
10         10         10 



#c 
library(caret)
library(rpart)
library(rpart.plot)

control <- trainControl(method = "none")

set.seed(1401)
tree_fit <- train(
  Species ~ .,
  data = train_data,
  method = "rpart",
  trControl = control,
  tuneGrid = data.frame(cp = 0.01)
)

print(tree_fit)
rpart.plot(tree_fit$finalModel, extra = 0)

#d 
tree_pred <- predict(tree_fit, newdata = test_data)

tree_results <- data.frame(
  observed = test_data$Species,
  predicted = tree_pred
)

print(head(tree_results))
print(length(tree_pred))


#e)

tree_cm <- confusionMatrix(
  data = tree_pred,
  reference = test_data$Species
)
tree_cm$table

#f
#The first spllit uses Petal.length with a cutoff of 2.4 cm. The terminal all the way to the left node predicts setosa.

#2
#a
set.seed(1402)
forest_25 <- train(
  Species ~ ., data = train_data, method = "rf",
  trControl = control, tuneGrid = data.frame(mtry = 2),
  ntree = 25, importance = TRUE
)
set.seed(1402)
forest_100 <- train(
  Species ~ ., data = train_data, method = "rf",
  trControl = control, tuneGrid = data.frame(mtry = 2),
  ntree = 100, importance = TRUE
)
set.seed(1402)
forest_500 <- train(
  Species ~ ., data = train_data, method = "rf",
  trControl = control, tuneGrid = data.frame(mtry = 2),
  ntree = 500, importance = TRUE
)
forest_500
#The summary:
#Random Forest 

#120 samples
#4 predictor
#3 classes: 'setosa', 'versicolor', 'virginica' 

#No pre-processing
#Resampling: None

#b
forest_comparison <- data.frame(
  trees = c(25, 100, 500),
  oob_error = c(
    forest_25$finalModel$err.rate[25, "OOB"],
    forest_100$finalModel$err.rate[100, "OOB"],
    forest_500$finalModel$err.rate[500, "OOB"]
  )
)
ggplot(forest_comparison, aes(trees, oob_error)) +
  geom_line() + geom_point(size = 3) +
  scale_x_continuous(breaks = c(25, 100, 500)) +
  scale_y_continuous(limits = c(0, NA)) +
  labs(x = "Number of trees", y = "OOB error (proportion)",
       title = "Three random forests: same data and mtry") +
  theme_bw()

#c
# THe forest with the lowest plotted OOB error are the forest with the number of trees 25,100, and 500. There is no change in the graph on the y-axis. 

#d
oob_curve <- data.frame(
  trees = 1:500,
  oob_error = forest_500$finalModel$err.rate[, "OOB"]
)
ggplot(oob_curve, aes(trees, oob_error)) +
  geom_line() +
  scale_y_continuous(limits = c(0, NA)) +
  labs(x = "Number of trees used so far",
       y = "OOB error (proportion)",
       title = "OOB error as the 500-tree forest grows") +
  theme_bw()
#From 0-100 number of trees there is actually some very hihg fluctuation with there being up and down spikes from 0.045 OOB error and 0.065 OOB error. There is a huge fluctuation at 0 number of trees, then at like 20-40 number of trees the OOB error goes up and down from 0.0055 back to 0.05 then at like 70-75 trees it increases from 0.05 to like 0.056 OOB then regulates itself back to 0.05 OOB after 100 until infitinity. 

#e)
forest_importance <- varImp(forest_500)
plot(forest_importance)
# The measuerments with the largest scores are Virginica Pedal.Width, Setoasa Petal.Width, and Versicolor predal width. 

#f) 
forest_pred <- predict(forest_500, newdata = test_data)
length(forest_pred)
forest_cm <- confusionMatrix(
  data = forest_pred, reference = test_data$Species
)
forest_cm$table

#           Reference
#Prediction   setosa versicolor virginica
#setosa         10          0         0
#versicolor      0         10         2
#virginica       0          0         8




