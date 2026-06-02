# A CNN-based Approach to the Detection of SQL Injection Attacks

_Source extraction: MarkItDown + OCR cleanup_

## Abstract

SQL injection has always been a major threat in the

field of web application security. Traditional methods such as the rule-matching-based SQL injection detection solutions, which are inefficient to cope with the ever-changing SQL injection techniques and there is always a risk of bypassing variants. In this paper, we extract SQL injection attack related payloads from network flow and propose a SQL injection detection model based on Convolutional Neural Network (CNN), which can take the advantages of high-dimensional features of SQL injection behavior to deal with this issue. The proposed approach was tested in a real-traffic case study along with ModSecurity, which is the representative rule-matching-based method. The experimental results show that the CNN based model has higher accuracy, precision and recall rate, which validate its detection effectiveness and robustness against obfuscation of attacks.

## Keywords

CNN; SQL Injection; ModSecurity

With the development of computer technology, people have

completely entered the Internet era, and the development of web applications has brought great convenience to people's lives.
Behind this convenience, the importance of web application

security is becoming more and more important. OWASP [1] publishes and ranks the top 10 security threats facing current web applications every few years. In the OWASP TOP 10 in 2013 and 2017, the injection attack was ranked first, which proved its importance and harmfulness.

INTRODUCTION

SQL injection is an exploit behavior which occurs at the

application layer. It refers to the behavior of an attacker bypassing the web application access control to directly manipulate the database, which threatens the confidentiality, integrity, and availability of the application system. Halfond [2] proposed that there are many ways to exploit SQL injection, which can be classified with Tautologies, Illegal/Logically
Incorrect Queries, Union Query, Piggy-Backed Queries, Stored

Procedures, Inference, Alternate Encodings. Nagpal [3] adds
Blind Injection and Timing Attacks to the above classification.

In order to deal with a wide variety of Structured Query

Language Injection Attacks (SQLIAs), traditional detection methods such as rule-based web application firewall (WAF) are widely used, but the new types and variants of SQLIAs challenge the effectiveness and robustness of traditional rule- based detection methods, which in other words of accuracy, precision and recall rate.

In recent years, machine learning has made remarkable

breakthroughs and developments in many fields such as image recognition and natural language processing. Many security researchers have put forward many ideas on how to apply machine learning to the security field. In order to make up for the shortcomings of traditional SQLIAs detection methods, machine learning methods are considered for the detection of
SQLIAs. In this paper, we will explore the feasibility of applying

the convolutional neural network algorithm to SQLIAs detection and compare it with a typical traditional detection method ModSecurity.

## Il. Related Work

Traditional SQLIAs detection methods come in many forms,

such as pattern matching, taint analysis, parser, static and dynamic analysis.

The most common method among them is pattern matching.

It is the earliest method of SQLIAs detection. It classifies user

input by matching the registered patterns, such as AMNESIA [4] proposed by Halfond. In this method, models of all types of queries that an application might legally use are modeled, and any queries that are sent to the database will then be model checked to determine if they are normal or injected. This pattern matching can be seen as a static analysis method. On this basis, a combination of dynamic taint analysis [5] has been proposed.
This method treats user input data as tainted data, and when the

data is used for unsafe operations such as retrieving passwords or accessing files, it is judged by matching with the registered mode.

The parser method is also a commonly used SQLIAs

detection method. It analyzes the syntax of the SQL query and matches the user input data as a parameter with the registered data type to determine whether it is malicious or benign. Based on this concept, Buehrer [6] proposed a new parser method, which extracts static state and dynamically exchanges input data when sending SQL requests, and combines dynamic and static analysis to perform syntactic matching.

In addition, Rauti [7] proposed a method of direct integration into the database source code, symbolizing the support of different instruction sets through the SQL server for each application call. Chenyu [8] analyzes and detects semantic intent by transforming SQL strings into determined finite automata.

»_ IEEE computer ® Peociety

BASTA [9] et al. proposed a method for classifying eigenvectors based on genetic ambiguities and rules.

Machine learning-based SQLIAs detection methods are

mainly divided into two categories, based on traditional machine learning algorithms such as Naive Bayes, support vector machines, etc., and deep learning based algorithms such as
DNN, RNN, and so on.

Rawat [10] proved the feasibility of applying SVM to SQLIAs. Affer that, Kar [11] converted the query string into a token, and then generated a token map and a node centrality map to train the SVM classifier. In their diagrams, the relationship between nodes is based on the distance of the token. Joshi [12] used the naive Bayesian algorithm to detect SQLIAs, and Komiya [13] compared the effects of several different traditional machine learning algorithms for detecting SQLIAs. Recently, Fang et al. [14] proposed WOVSQLI, an LSTM-based SQLIAs detection method, which uses syntax analysis to convert SQL constituent elements into tokens, and then calculates the positive-negative likelihood ratio by token and defines it as the characterization word vector. Finally, the SQLIAs detection classification model is established by using LSTM and token word vector sequences.

Traditional methods such as pattern matching are difficult to

deal with a new exploit and easy to be bypassed according to their detection patterns. Traditional machine learning based detection methods may involve too many manual feature engineering works and difficult to build high-dimensional features. To solve these issues, this paper proposes a detection method based on convolutional neural network and tests its effectiveness ina real-traffic case study. Finally, we compare the experimental results with ModSecurity in the same tests setup.

## Il. Method

We propose a SQL Injection attacks detection method based

on convolutional neural network. In this paper, the traffic received by the victim host is used as the research object.
Through the data collection and sanitization of the traffic, the

payload of the SQL injection attacks is carved. After constructing the CNN network model, payload data can be used as the input data for model detection to report if the traffic contains SQL Injection attacks.

A. Data Collection

The purpose of this paper is to detect the SQL injection

behavior information contained in the traffic. Therefore, in the step of data collection, we use the packets transmitted by the network received by the victim host as the primitive data, which contains complete traffic information.

B. Data Sanitization

The traffic data contains complete traffic information that

needs to be cleaned to remove information that is not relevant to the study. The specific process includes two steps. Firstly, we should extract event information from the complete traffic data, and obtaining corresponding log data, and then we need extract the corresponding URL payload from the log data to complete the data cleaning work. After the data cleaning is completed, we finally extract the valid information needed for the detection.

C. Data Normalization

Through the previous data acquisition and sanitization

operations, we finally get the payload data in string format. In order to convert it into the legal input data format for the CNN model, a further vectorization processing is needed.

1) URLdecode Processing

After getting the payload raw data, we need to perform

URLdecode processing to convert the data in string format into

an array of word strings.

2) Training Vectorization Model

After URLdecode processing, we use the mature toolkit

gensim to perform word to vector training. The payload data processed by URLdecode processing constitutes the corpus as training data, so as to obtain the trained word vector model.

3) Vectorization

Using the trained word vector model, each string element in

the array is vectorized to obtain a float array with a normalized value range. Finally, the string array obtained by URLdecode processing will be converted into an array consisted of float numbers. The resulting array is used as an input data for the convolutional neural network model.

D. Building CNN Model

‘A convolutional neural network is a kind of feedforward neural network. Its artificial neurons can respond to a part of the surrounding elements in the coverage, extract the features of the data through convolution functions and extract _high- dimensional features from the low-dimensional features of the data. It has excellent performance in large image processing.
Afier the flow data is vectorized, the flow data can be converted

into the format of the image data, which can be easily processed by CNN.

CNN networks are highly similar to ordinary neural

networks, and they all consist of neurons with learnable weights and bias constants. Each neuron receives some input and does some dot product calculations, and the output is the score for each category. Some calculation techniques in the common neural network are still applicable here. The convolutional layer is a unique structure of the CNN network. Each convolutional layer is composed of several convolutional units, and the parameters of each convolutional unit are optimized by a back propagation algorithm. The purpose of the convolution operation is to extract different features of the input. The lower layer convolution layer may only extract some low-level features, and more layers of the network can iteratively extract more complex features from the lower-level features.

To make the CNN model work, we should define the format

of the input data. And the format is defined by multiplying the maximum feature-length obtained during the data vectorization process by the maximum feature number.

‘As shown in Figure 1, the complete CNN model should include several convolutional and pooling layers, a fully connected layer, or an additional hidden layer to refine the model. It will finally get the output by processing the input data.

roou
SS eS

LJ tr — cose ~ contin Kc 4 Fig. 1

CNN General Model

roo

Tidden

Layer

Convolutional layer. The role of this layer is for

convolution calculation of data.

Pooling layer. This layer is used for feature

dimensionality reduction, which can compress the number of data and parameters, reduce over-fitting, and improve the fault tolerance of the model.

Fully connected layer. The function of this layer is to

connect all the features and send the output value to the next layer.

Hidden layer. The role of this layer is to make the final

processing before passing the output value to the classifier, further reducing the possibility of data over- fitting, thus improving the generalization ability of the classifier.

## Iv. Experiment

A, Dataset

In this experiment, we collected SQLIAs malicious traffic

and normal traffic from several aspects. The data used in the experiment is mainly divided into two parts, one is the training dataset used to train the CNN model, and the other is the real data used to compare the detection efficiency of the CNN model and the traditional method ModSecurity.

In order to obtain high-quality training data, on one hand, we

collected datasets in the field of information security with a widely adoption rate such as UNSW-NBI5, KDD99, HTTP CSIC 2010 datasets, etc. On the other hand, we collected some public SQL injection cases and extracted labeled payload data from them as validation dataset.

To avoid the common over-fitting issue in the field of

machine learning, we build training dataset and test datasets from totally mutual exclusive different data sources. What’s more, we use both manual conducted SQL injection techniques and automatic hacking tools to generate real attacks data for building the validation dataset. In order to avoid the attack type being too single in the attack process, we also randomly extract small amounts of data from the training set for the improvement and supplement of the test set.

TABLE . COMPOSITION OF EXPERIMENT DATASET

SQL Injection Payloads Normal Payloads

Training 35393 34500
Data

Test Data 1079 1074

As shown in Table I , the training dataset includes 35,393 SQL injection payloads and 34,500 normal payloads. The

verification data set includes 1079 SQL injection payloads and 1074 normal payloads.

B. Data Processing

In this experiment, we used the DVWA experimental

environment and SQLmap for real attacks and achieving the expected results of a successful data dump of the database. At the same time, we implemented a crawler script for DVWA web page emulated normal access. The tepdump tool on the victim host is used to capture and save the network traffic, which completes the data collection operation of the experiment.

The Zeek [15], which is a powerful network analysis framework, can comprehensively log what it sees and provides a high-level archive of a network's activity. In this paper, we mainly focus on the http log file as the research object. By writing a Zeek script, we can extract all the payloads from each http session, which completes the data sanitization process of the experiment.

C. Building CNN Model

In this paper, we define the maximum number of features as

16 to determine the size of the input data. As shown in Figure 2, the CNN model used in this paper has three convolutional layers CONVI1, CONV2, CONV3, three pooling layers POOLI, POOL2, POOL3, one full connectivity layer FC and one hidden layer HL.

“Sia root] roo12) rots a input — coxvi cosa) coxvs x mates _ utp Fig. 2. CNN Experimental Model ¢ Convolutional layer. In this model, the three

convolutional layers all adopt the same convolution mode padding="same", the same excitation function "relu". The difference between the three layers of convolutional layers is that the convolution kernels are respectively designed with the architecture POOL1:16@3* 3, POOL2: 32@4*4, POOL3: 64@5*5, which gradually increases the size and number of its convolution kernel, and extracts higher dimensional features.

Pooling layer. In this model, the three pooling layers are

all processed by the maximum pooling operation, and the size of the pooling core are all designed to be 2*2.

Fully connected layer. Each node of the layer is

connected to all nodes of POOL3 to combine the features extracted from the front. To reduce overfitting, we should add a dropout operation.

Hidden layer. The role of this layer is to make the final

processing before passing the output value to the classifier, further reducing the possibility of data over-

fitting, thus improving the generalization ability of the classifier.

D. Comparative Experiment

In this paper, the experiment consists of two main parts. The

first part is to propose and implement a CNN-based SQL injection detection model, and real attack data is used to verify its effectiveness. The other part is to use traditional detection methods as a comparative experiment. In this experiment, we picked ModSccurity, a rule-matching-based SQL. injection detection method, as a representative of the traditional method in this experiment.

ModSecurity is an intrusion detection and prevention engine,

which is mainly used for web applications, so it can also be used as a web application firewall (WAF). It is an open source, cross- platform WAF module which can be used as an Apache web server module or a standalone application. As far as the Apache web server is concerned, ModSecurity is an indispensable module for providing security. As of February 1, 2019, the latest technical survey report provided by W3Techs shows that Apache accounts for 44.0% of the web server field, which means its market share is still the largest. Therefore, based on the breadth, importance and perfection of its application, we believe that ModSecurity can be used as a representative of the traditional rule-matching-based SQL injection detection method.

In order to verify the detection efficiency of ModSecurity,

we built a new experimental environment and configured the
OWASP rules for the ModSecurity module. Then we used the

payloads in the test set as input to determine the detection results.

## V. Evaluation

A. Evaluation Metrics

In this experiment, we will use the four indicators of

Accuracy, Precision, Recall and F1 as the evaluation criteria for the model detection results. The formulas for the four evaluation indicators are calculated as follows:

Accuracy = TPH TN __ qd) TP+FP+TN+FN

a TP

Precision = [Purp (2) TP

Recall = TPaEn (3) ri=— (4)

2TP+FP+FN

In these formulas, TP is short for True Positives, which

means that malicious traffic is identified as malicious traffic, TN is short for True Negatives, which means that normal traffic is identified as normal traffic, FP is short for False Positives, which means that normal traffic is identified as malicious traffic, FN is short for False Negatives, which means that malicious traffic is identified as normal traffic.

In essence, the accuracy rate represents the proportion of all

samples with correct predictions to the total sample size; the precision rate indicates how many predicted positive samples are real positive; the recall rate represents how many are correctly predicted in the real positive examples in the sample:
FI is the harmonic mean of precision and recall. Through the

above several indicators, we can comprehensively examine some aspects of the performance of the classifier.

B. Experimental Results

TABLE IL EVALUATION RESULTS OF SQLIAS.

Accuracy Precision Recall FI

CNN 0.9950 0.9898 1.0000 0.9949 ModSecurity 0.9689 0.9486 0.9916 0.9696

The code used in the experiment is open sourced on

https://github.com/skykami/detect_traffic_sqlias CNN.

As the experimental results shown in Table II, the CNN-

based method has higher accuracy, precision, recall rate and F1 value than the traditional rule-matching-based ModSecurity detection method. The level of F1 indicates the performance of different methods.

## Vi. Conclusion

It can be seen from the experimental results that among the

various indicators, the detection method based on CNN model has certain improvement compared with the rule-matching- based method. It is proved that the SQL injection detection method based on the CNN model is effective and feasible.

In future works, we will do more in-depth research from

several aspects. First of all, we will expand the dataset. It can be said that the quality of the dataset has a decisive influence on the performance of the deep learning model. Therefore, using traffic with more different types of real attacks to increase the richness of the dataset can optimize the deep learning model. Secondly, it is necessary to add more types of intrusion detection capabilities to the CNN model. Finally, it is necessary to evaluate more deep learning based intrusion detection methods to find out their individual pros and cons.

ACKNOWLEDGMENT

This work was supported by the Fundamental Research

Funds for the — Central. ~—- Universities.» (Grant

No.3132018XNGI1815 and 3132018XNG1814).

REFERENCES

OWASP, OWASP Top Ten 2017. available at: https://goo.gl/mtRVS8e. [retrieved: March, 2019]

Halfond, W. G., Viegas, J., & Orso, A. (2006, March). A classification of
SQL-injection attacks and countermeasures. In Proceedings of the IEEE

International Symposium on Secure Software Engineering (Vol. 1, pp. 13-15), IEEE.

‘Nagpal, B., Chauhan, N., & Singh, N. (2017). A Survey on the Detection of SQL Injection Attacks and Their Countermeasures. JIPS (Journal of Information Processing Systems), 13(4), 689-702.

Halfond, W. G., & Orso, A. (2005, November). AMNESIA: analysis and monitoring for NEutralizing SQL-injection attacks. In Proceedings of the

0]

22]

G3]

4]

20th IEEE/ACM international Conference on Automated sofware engineering (pp. 174-183). ACM.

Haldar, V., Chandra, D., & Franz, M. (2005, December), Dynamic taint propagation for Java. In Computer Security Applications Conference, 2st Annual (pp. 9-pp). IEEE.

Buehrer, G., Weide, B. W., & Sivilotti, P. A. (2005, September). Using parse tree validation to prevent SQL injection attacks. In Proceedings of the Sth international workshop on Software engineering and middleware (pp. 106-113). ACM

Rauti, S., Teuhola, J., & Leppiinen, V. (2015, August). Diversifying SQL to prevent injection attacks. In Trustcom/BigDataSE/ISPA, 2015 IEEE (Vol. 1, pp. 344-351). IEEE.

Chenyu, M., & Fan, G, (2016, August). Defending SQL injection attacks based-on intention-oriented detection. In Computer Science & Education (ICSE), 2016 111th International Conference on (pp. 939-944). IEEE. Basta, C., Elfatatry, A., & Darwish, S. (2016). Detection of SQL Injection
Using a Genetic Fuzzy Classifier System. International Journal of

Advanced Computer Seience and Applications, 7(6), 129-137,

[10]

oy

(12)

(13)

(14)

Rawat, R., & Shrivastav, S. K. (2012). SQL injection attack Detection using SVM. International Journal of Computer Applications, 42(13), 1-4,

Kar, D., Panigrahi, S., & Sundararajan, S. (2016). SQLiGoT: Detecting
SQL injection attacks using graph of tokens and SVM. Computers &

Security, 60, 206-225.

Joshi, A., & Geetha, V. (2014, July). SQL Injection detection using machine learning. In Control, Instrumentation, Communication and ‘Computational Technologies (ICCICCT), 2014 International Conference on (pp. 1111-1115). IEEE.

Komiya, R., Paik, I., & Hisada, M. (2011, September). Classification of malicious web code by machine learning. In Awareness Science and Technology (iCAST), 2011 3rd International Conference on (pp. 406- 411), IEEE

Fang, Y., Peng, J., Liu, L., & Huang, C. (2018, March). WOVSQLI:
Detection of SQL Injection Behaviors Using Word Vector and LSTM. In

Proceedings of the 2nd International Conference on Cryptography, Security and Privacy (pp. 170-174). ACM.

Zeek, available at: https://github.com/zeek/zeek / [retrieved: March, 2019]
