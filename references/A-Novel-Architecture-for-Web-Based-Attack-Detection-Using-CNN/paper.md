# A Novel Architecture for Web-Based Attack Detection Using Convolutional Neural Network

Journal Pre-proof
DOI: https://doi.org/10.1016/j.cose.2020.102096

_Source extraction: MarkItDown + OCR cleanup_

Reference: COSE 102096

To appear in: Computers & Security

Received date: 13 April 2020

Revised date: 29 September 2020

Accepted date: 22 October 2020

tack Detection Using Convolution Neural Network, Computers & Security (2020), doi:
https://doi.org/10.1016/j.cose.2020.102096

of a cover page and metadata, and formatting for readability, but it is not yet the definitive version of record. This version will undergo additional copyediting, typeset and review before it is published in its final form, but we are providing this version to give early visibility of the article. Please note that, during the production process, errors may be discovered which could affect the content, and all legal disclaimers that apply to the journal pertain.

© 2020 Published by Elsevier Ltd.

A Novel Architecture for Web-Based Attack Detection Using

Convolution Neural Network

## Abstract

Unprotected Web applications are vulnerable places for hackers to attack an organization's network. Statistics show that 42% of Web applications are exposed to threats and hackers.
Web requests that Web users request from Web applications are manipulated by hackers to

control Web servers. Web queries are detected to prevent manipulations of hacker’s attacks.
Web attack detection is extremely essential in information distribution over the past decades.

Anomaly methods based on machine learning are preferred in the Web application security.

This present study aimed to propose an anomaly-based Web attack detection architecture in a

Web application using deep learning methods. The architecture structure consists of data

preprocess and Convolution Neural Network (CNN) steps. To prove the suitability and success of the proposed CNN architecture, CSIC2010v2 datasets were used. The proposed architecture performed detection of Web attacks, using anomaly-based detection type. Based on the experimental results of the study, the proposed CNN deep learning architecture presented successful outcomes.

## Keywords

Web attack detection, cybersecurity, anomaly-based detection, deep learning,

convolutional neural network

## 1. Introduction

Web applications have been the most used applications of the Internet due to high rate usage of the Internet. Web applications enable organizations to increase their revenue and improve their business processes, such as adopting a virtualization or business platform in the supply chain [1]. The Internet has changed business life dramatically through the ‘stay connected’ feature which enables the users to interact with each other anywhere and anytime [2-4]. The
Internet has contributed significantly to the development of various types of Internet-based

computing institutions, such as information technologies [5], cloud computing [6], and mobile cloud computing [7]. Running application services are not dependent on computing resources, but various services such as software, storage, and servers are sent to the user's computers or devices using Web applications over the Internet [8].

Availability and over-usage make Web applications target of cyber-attacks. Attackers try to

make the Web application unavailable by sending a malicious request [9]. Attackers could compromise a vulnerable Web application, thus compromising the confidentiality, integrity, and availability of the organization's resources [10-12]. This might result in financial loss and unrecoverable damage to organizations. Cyber-attacks can damage Web applications in different ways, destroying specific resources, stealing data from databases, service disruption, or access to the Web application. Structured Query Language (SQL) injection [13], cross-site scripting (XSS) [14], server-side include [15], broken authentication [16] are defined as Web application security risks at Top 10 Security Vulnerabilities 2013 report [17] by Open Web Application Security Project (OWASP).

In literature, there are many studies about Web application attack detection and prevention.

However, these studies show that the number of Web-based cyber-attack detection studies are

still limited due to insufficient dataset. Intrusion detection and prevention are powerful

techniques for detecting Web attacks. This study specifically aims to detect Web attacks using anomaly-based detection performing Convolution Neural Network (CNN). CSIC2010v2 [18,19] datasets were used which are specially created for Web attack detection research.

There are two types of intrusion detection methods: one of them is signature-based detection and the other is anomaly-based detection. Signature-based detection is a method of misuse or pattern matching especially used for assign, and particularly for known attacks. Anomaly- based detection is used for zero-day and unknown attack detection by examining data attitude and structure. Anomaly-based detection is an intrusion detection type that detects data different from the standard traffic type [20, 21].

This study is composed as follows: In section 2, related works are discussed. In section 3, material and methods are provided which include datasets, a brief review of CNN, and indicators. In section 4, proposed CNN architecture is presented. In section 5, results and discussion are given. Section 6 concludes the paper.

## 2. Related

Works

Many anomaly-based detection studies proposed on literature by researchers on Web

applications and studies applying cyber-attack detection on Web applications using machine learning methods are discussed as follows.

Torrano-Gimenez et al. proposed a study that performed static and dynamic detection in [22] to specify some kind of attacks. Nguyen et al. [23, 24] suggested a generic feature selection and selected features using CSIC-2010 to detect Web-based cyber-attacks. The selected 30 proper features are used for anomaly-based cyber-attack classification in the CSIC2010 dataset. Nguyen et al. [25] proposed an adaptive detection model based on an ensemble of different classification accuracy which is 72.78% for NaiveBayes, 82.79% for BayesNetwork, 74.73% for Decision Stump, 72.46% for RBFNetwork, 81% for Majority Voting, 82.1% for Hedge/Boosting, 90.52% for A-IDS and 90.98% for A-ExIDS which outperforms similar algorithms. Kozik et als [26] proposed a method that used HTTP request headers for classification to detect Web-based attacks, whose proposed method detection rate is 94.46%. For Web-based attack detection, Epp et al. [27] proposed an anomaly-based detection model using SVM. Authors. used CSIC2010 and CSIC2012v2 datasets and achieved a reasonable performance. The proposed method average FI score is 0.93 and the average TPR is 0.95. Tian el al. [28] designed a study to detect Web-based attacks and they used the designed study on edge devices. Authors used the Cloud to deal with the Internet of Things, and multiple deep models were used simultaneously to increase the stability and ease updating of the system. The authors implemented experiments on the system with two concurrent deep models and compared the system with existing systems by using CSIC2010, FWAF, and HttpParams datasets. To protect Web applications against Web-based attacks, Luo et al. [29] proposed a new malicious URL detection method based on deep learning. The authors used the URLs that were represented as inputs to a composite neural network for automatic encoding and detection to represent the URLs by using CSIC2010 dataset. Jin et al. [30] proposed a Web-based attack detection using AutoEncoder and RNN to figure out payload- based Web attacks. The proposed study results show that both networks have a very promising performance in detecting Web attacks. Zhang et al. [31] presented a study using a deep learning method to detect Web attacks by using CNN. The experimental results on dataset CSIC2010 show that the designed CNN has a good performance and the method achieves satisfactory results in detecting Web attacks. Wang et al. [32] developed a study that

explores the deep learning methods and evaluates CNN, LSTM, and their combination method. By comparing with the traditional methods, experimental results show that deep learning methods can greatly outperform the traditional methods. Besides, they also analyze the different factors influencing the performance.

Machine learning models have enabled successful studies on intrusion detection through the

classification of Web application attacks. In this study, a model has been proposed to prevent
Web-based cyber-attacks by using CNN which is one of the deep learning methods.

3.0. Material and Method

In this section, the materials and methods used in the study are briefly explained. In addition to the nonlinear activation function, CNN is a deep neural network method consisting of hidden layers with convolution and subsampling functions. CSIC2010v2 HTTP dataset was used to test the proposed CNN deep learning model.

3.1. Indicators

Evaluation metrics to estimate the classification measures are required in scientific studies. It

consists of classes labeled as normal or anomaly. In this study, the following most commonly used evaluation metrics are considered.

True Positive (TP); is an outcome where the model correctly predicts the positive class. True Negative (TN); is an outcome where the model correctly predicts the negative class. False Positive (FP); is an outcome where the model incorrectly predicts the positive class. False Negative (FN); is an outcome where the model incorrectly predicts the negative class.

Accuracy; refers to the ratio of accurately detected data to the entire test dataset. The higher the accuracy value, the more successful the ML model. Accuracy serves as a good measurement for the test dataset, which contains balanced classes and it is defined as in equation (1).

TP+TN

Accuracy = ——————_ y TP+TN+FP+FN

qd) Precision; refers to the ratio of correctly classified attack data to the number of all classified attack data. If the precision is higher, the ML model is better, and it is defined as in equation

(2).

TP TP+EFP

Precision =

(2) True Positive Rate (TPR): TPR is the number of connection data correctly classified to the normal class. It is also called as Recall. TPR estimates the ratio of the correctly classified

attack connection records to the total number of attack connection records. TPR is defined as follows.

TP TP+FN

TPR = Recall =

G)

Fl-Score: Fl-Score is a harmonic mean of Precision and Recall. Fl-Score is defined as follows.

F1—Score = 2x (

Precision x Recall

Precision+Recall ) @) True Negative Rate (TNR): TNR is the number of connection records correctly classified to the anomaly class. It is the number of items correctly identified as negative out of total negatives. TNR is defined as follows.

TN TP+FP

TNR=

(5)

False Positive Rate (FPR): The number of normal connection records wrongly classified to the anomaly connection record. FPR is defined as follows.

FP.

FP+TN

FPR=

(6)

False Negative Rate (FNR): FNR is the proportion of the individuals with a known positive condition for which the test result is negative. This rate is sometimes called the missing rate which is the number of anomaly connection records wrongly classified into the normal connection record.

FN FN4+TP

FNR=

(7)

Receiver Operating Characteristics (ROC) curve is plotted based on the change between the TPR on the y-axis and the FPR on the x-axis on different axes. Area Under the ROC Curve (AUC) is the size of the area under the ROC curve used in conjunction with ROC as a benchmark for machine learning models. If the AUC is higher, the machine learning model is better.

1_TP EP AUC = fy TP+FN TN+PP

(8) 3.2. Convolutional Neural Network (CNN)

CNN is a deep neural network method mostly used in image processing studies. Unlike multi- layered Artificial Neural Network (ANN), CNN is the special neural network in which at least one of its layers is used in a convolution process instead of matrix multiplication. CNN model consists of an input layer, convolution layer, pooling or subsampling layer, fully connected layer, and output layers.

Deep learning models are an ANN model. However, deep learning algorithms differ

structurally and numerically from ANNs. Their main difference is that CNN consist of tens, hundreds, and even thousands of hidden layers, depending on the need of the system. CNN is a deep learning model in which the linear regression process performed for each step in the ANN is represented by a convolution process. CNN was first introduced by LeCun et al.[33] for image processing. The first model consisted of two basic features: Spatial Shared Weights and Spatial Pooling. LeCun et al. [34] developed CNN algorithms and published the second CNN version as LeNet-5 in 1998. They applied the model on several bank images to increase handwriting number classification success and achieved success in the first 7 levels.

rnal Pre of

CNN consists of three basic layers; convolution layer, pooling or sub-sampling layer, and

fully-connected layer. An exemplary CNN architecture depicted by LeCun is shown in Figure 1.

C3:f. maps 16@10x10

fen C1: feature maps SA: f. maps 16@5x5 6@28x28

$2: . maps

32x32 6@t4xt4

i
Full connection Gaussian connections

Convolutions ‘Subsampling —__Convolutions_ Subsampling Full connection

Figure 1: Basic CNN architecture introduced by LeCun [34]

CNN aims to learn the abstract features of images by using convolution and pooling

processes. Features learned in the first layers of the CNN system consist of basic properties such as edges, curves, and colors. The features learned by the last layers consist of the holistic structures, shapes, and parts of the objects in the image. Thus, the object in the image becomes clearer as moved from the first layer to the last layers. It has been determined that this learning style has similar features to the cortex.of the human eye. CNNs, like human beings, can see the small pieces of the image first and see the big table consisting of the combination of these pieces in the following layers.

In the CNN model, the input data are.images*that are digitalized and converted into matrix format. The matrix consists of width, height,and color dimensions. If the input image has the gray color level, the matrix consists of a total of 2 dimensions: width, height, and one color (such as 512x512x1, the trailing 1 represents a gray color). If the image consists of colored data in RGB format, the input matrix consists of three dimensions, each of which represents a color (such as 512x512x3, the trailing 3 representing color tints of red, green, and blue). The basic process that CNN use to determine the attributes in an image is the convolution process. CNN learns the features from the data in this matrix format. The basic process that CNN use to determine the features is the convolution. The convolution takes place by moving the kernel matrix, which is a smaller matrix, on the input matrix. Thus, the features of the input matrix are mapped. The convolution process is repeated to cover all image pixels by shifting to the right and. down on the image matrix. The mathematical operation performed in the convolution process is the sum of multiplication of the overlapping image pixels and the kernel pixels, and then adding the error value (bias) to these results. Thus, the result obtained in each process represents a pixel of the new feature map. The neuron representation is given in Figure 2 and the basic convolution process is given in Figure 3.

Input Kernel Activation

pixel pixel Function

Figure 2: Simple neuron representation of CNN

x represents the pixels in the input image, w represents the pixels in the kernelled image, b represents the bias value, y represents the feature map pixel, and f is the activation function.

Input Image (5 x 5 x 3) (RGB)

Kernel (3 x3x 3) Feature Map (3 x 3 x 3)

Figure3: Basic convolution process

The convolution operation.is obtained by multiplication of the input data matrix and the

kernel data matrix and sum of the bias term. An input matrix (5x5x3) and a kernel matrix (3x3x3) are given inthe figure 3. In the figure 3, a new feature map in dimensions (3x3x3) is created by moving the kernel matrix over the input matrix. The size of the created feature map varies depending on the size of the input image, the filter size, the number of empty edges on the input, and.the number of steps of the kernel on the input.

3.2.1. Input Layers

ANN consists of three layers as input, hidden and output layers. The input layer is used to input data to the neural network for training. Even if CNN is a type of deep learning, it is also an ANN. The architecture of CNN is formed in the input, hidden and output layers respectively as in the standard ANN structure. Image is used as input data in the first layer of
CNN. The image pixels entered from the input layer are converted to numerical expressions.

Tf an input is a colored image or grey level, each pixel is expressed in numerical values between 0-255. If the input is black and white, the pixels of the image are expressed in values of Oor 1.

rnal Pre-proof

Numeric values representing one pixel of the input are stored in a matrix. The matrix property may vary depending on the properties of the image; for example, a 16x16x1 matrix design for a grayscale image of 16x16 pixels. 16x16 is width x height and 1 is grayscale dimension. A vector with 16x16x1 = 256 elements can be displayed as a vector. If the image is colored, the matrix size is 16x16x3, and the matrix is made into the vector, a vector consists of 16x16x3 = 768 elements. The colored inputs are represented directly in 3 dimensions. Each dimension is called the channel because each input has RGB (Red, Green, Blue) channels. Large size inputs increase memory usage in the training of the CNN, causing the calculations speed to slow down. However, more feature extraction can yield effective results for a more successful prediction. Likewise, small inputs can provide less memory usage and speed up calculations for neural network training. To obtain the best accuracy in a neural network model, it is necessary to create the optimum network. Thus, the accuracy of the predicted outputs can be as successful as desired. Therefore, an accurate input size can be selected, by considering the criteria such as the success and determination of the neural network.

3.2.2. Convolution Layer

Convolution extracts features from an input image and preserves the relationship between

pixels by learning image features using small squares of input data. In the convolution layer, new features are extracted by applying the sum of matrix multiplication process between kernel and input (image). Applied kernel sizes can vary from 2x2, 3x3, 5x5, and are represented by a matrix of the specified size. Applied kernel to input data are used to extract a different feature.

How to select and apply kernels to the data coming from the input layer is very important. A large size of kernel causes some of the features to be overlooked in the input data. The coefficients of the kernels represent the weights in ANN. As a result of each iteration, these kernels coefficients are trained. According to the trained values, these kernels coefficients are updated and new kernels are obtained.

In the input data, kernel passed on all pixels respectively. The input data coefficient and the kernel coefficient are multiplied and this process is performed separately for each channel of the input data. The results,obtained for each channel are calculated separately by the sum of the matrix multiplication process, and this obtained value is written to the point corresponding to the output data.

Multiplication process is a mathematical operation that takes inputs such as image matrix and

a kernel. In figure 4, the multiplication process is given. The size of the output is the total number of unique kernels that can be extracted from the image.

e An image matrix of dimension is h*w*d, e Akernel is fi,*f,*d, e Outputs a volume dimension is (h - fh +1) *(w-fw+1) *1

A)

ON

fw

(Kernel) w—fw+t (Qutput Dimension)

(Image) Figure 4: Image multiplies kernel matrix

The kernel size is smaller than the image size. You can consider a small two-dimensional 5x5 image with binary pixel values and an another 3x3 matrix. The 3x3 matrix is known as a kernel, and the matrix devised by gliding over the image and determining the dot product is called the convolved feature or activation map or the feature map. Stride is the number of pixels by which slide the kernel over the original image [35].

3.2.3. Pooling

Pooling operation decreases the size of the image but preserves the important features in the image. The height and width of input data are reduced by pooling. Decreasing the height and width values accelerates the training of the neural network even if it causes loss of feature. The disadvantage of the pooling is the lack of parameters to be trained. Pooling has fixed kernel size and stride parameters. The most common type of pooling technique used is max pooling. In max pooling, you slide a window-of n x n where n is less than the side of the image and determine the maximum in that window and then shift the window with the given stride length. The complete process is specified in figure 5.

2 3 4 Max pool with 4 8 2x2 kernels and 6/8 stride 2 5.9

4\3)

MAX(3,4,7,9) = 9

Bip o}Re
CES

Figure 5: Max pooling process 3.2.4. Fully Connected Layer

The last layer of CNN is fully connected. Feature extraction, size reduction, and

normalization are performed before the fully connected layer. The training process should be performed according to the extracted features. The CNN weights are calculated according to the error rate and continue until the desired convergence value is obtained or a certain number of steps is completed.

3.3. Datasets

In this study, CSIC2010v2 HTTP dataset is used for experimentation and evaluation of the proposed model.

3.3.1. CSIC2010v2

Spanish Research National Council (CSIC) 2010v2 HTTP dataset, which was developed in 2010 at the Information Security Institute, is one of the most famous datasets and is widely used in the field of Web security. When compared with the old datasets, e.g., KDD99 and DRAPA, the CSIC2010v2 aim especially at Web attack detection, and this dataset contains 104,000 normal and 119,585 malicious requests created on e-commerce Web site shopping- cart application. The anomaly requests include attacks such as SQL injection, buffer overflow, information gathering, CRLF injection, XSS, and parameter tampering. CSIC2010v2 is the second version and improvement version of the prior dataset CSIC 2010, where some samples are not properly created. As a result, the former dataset leads to the bias results for some classification algorithms [18, 19].

## 4. Proposed Cnn

Architecture

In this section, anomaly HTTP request detection experiments are presented and discussed.

Malicious internal or external anomaly behaviors threaten Web, applications. To detect a

malicious threat, it is necessary to detect outlier behavior. Therefore, it is important to detect any malicious anomaly behavior. The proposed approach can detect more than one behavior of malicious threats; however, the ultimate goal is to detect one anomaly behavior per threat:
HTTP request URL, User-Agent, Accept-Language, Connection, Content-Length and payload

etc. HTTP anomaly detection can be divided into two categories: stream-based and payload- based. Stream data records statistics of the HTTP header and traffic, so stream-based anomaly detection is used to detect traffic attacks. The payload refers to the data portion of an HTTP packet and payload-based is used for anomaly detection. In this study, URL and payload parameters are selected because these parameters can be manipulated by internal or external threats and these parameters are composed of users’ behaviors. URL and payload parameters are important for classification as well. These two parameters extracted from raw data using HTTP methods such as GET, POST, and PUT. Anomaly and normal features are produced by using URL and payload via the convolution layer, and anomaly HTTP requests are determined.

4.1. Preprocess Dataset

Data preprocessing is the transformation of raw data into a trainable format. Raw data may contain incomplete, inconsistent, or inaccurate data. Data preprocessing is a proven method to solve such problems found in raw data. The HTTP requests in the CSIC2010v2 dataset are organized in a text form. Figure 6 shows an example and a piece of HTTP raw data randomly retrieved from the dataset. The data preprocessing aims to transform each record represented by characters to a specific numerical feature vector, which is appropriate for binary classification. This process involves six steps as follows. These steps are cleaning, missing values, noisy data, integration, reduction, and transformation [36].

POST hitp://localhost:8080/tienda I/publico/registr User-Agent: Mozilla/5.0 (compatible; Konqueror/3 Pragma: no-cache

Cache-control: no-cache

Accept: text/xml, application/xml,application/xhtml+xml,text/html;q=0.9,text/plain;q=0.8,image/png,"/*;q=0.5 Accept-Encoding: x-gzip, x-deflate, gzip, deflate

Accept-Charset: utf-8, utf-8:q=0.5, *:q=0.5

Accept-Language: en

Host: localhost:8080

Cookie: JSESSIONID=403F888D3F49706AB890D 1C9BB436EC9

HTTP/1.1 Linux) KHTML/3.5.8 (like Gecko)

rnal Pre of

ipplication/x-www-form-urlencoded am%F3n+1b%ESrico&precio=85 &cantidad=%27%3B+DROP+TABLE+usuarios%3B+SELECT+*+FROM +datos+ WHERE +nombre+LIKE+%27%25&B1=A%F ladir+al+carrito

Figure 6: Piece of the HTTP request

In the preprocess, firstly the header parts of the HTTP requests are removed. Since the header portions are generally the same in the HTTP requests dataset, they reduce the size of the data due to reduction of unnecessary data and eliminate the duplication of the data in datasets. The URL and payload portions of the HTTP request in datasets are selected. The most important reason for selecting URL and payload portions are the vast majority of Web attacks by manipulating URLs and payloads. The preprocessing is to segment the URL and payloads to a sequence of words. The URL and payload portions are uniquely parsed to create the dictionary cluster. Figure 7 shows a piece of HTTP request URL and payload.

http:/Mocalhost:8080/tienda /publico/anadir.jsp HTTP/1.1, id=2&nombre=Jam%F3n+Ib%E9rico&precio=85 &canti :%27%3B+DROP+TABLE+usuarios %3B+SELECT+*+FROM +datos+WHERE-+nombre+LIKE+%27%25&B 1=A %F ladir+al+carrito

Figure 7: URL and Payload of HTTP Request

The preprocessing consists of two steps. The first step is.the production of dictionaries; the second step is the production of matrixes. In all raw data, dataset is used to produce dictionaries. The URL and payloads are uniquely selected and split into variables and values (variable=value) by special variable and values filter which has special characters like “/”, “&”, “+”. etc. The number of same payloads indifferent HTTP requests are calculated as frequency by using the Bag-of-Words (BoW) technique. The BoW is a simple and flexible machine learning modeling method used to extract features from text. BoW is the histogram of words in a text, and every word count is considered as a feature. Thus, the frequency is determined how many times the URL and payloads are repeated in the whole dataset. The frequency is used as an important feature. In figure 8, dictionary production process steps are presented.

urnal Pre-proof

http://localhost:8080/tienda I publicoanadir jsp?id=2&nombre=am% F3n+Ib%E9rico&precio=85 &cantidad=%27%3B+DROP+TABLE+us uarios%3B+SELECT+*+FROM-+datos+WHERE+nombre+LIKE+%2 7% 25&B1=A%F ladir+al+carrito

+

Variable and Values Filter

t

http:/ocalhost:8080/tienda /publico/anadii id=2

nombre=Jam%F3n+Ib%E9rico

precio=85

cantidad=%27%3B+DROP+TABLE+usuarios %3B+SELECT+*+ FROM+datos+WHERE+nombre+LIKE+%27%25

BI=A%Fladirtal+carrito

Payloads

Bag of Word Filter

dictionaryID Payload dictionaryFrequency I nombe=Jam%F3+Ib%E9rico 127 2 precio=85 501 B : a BIZA%Fladirtal+carrito 245

Figure 8: Dictionary Production

After dictionary production, as shown in Figure 8, HTTP requests labeled as normal and anomaly in dataset were used for matrix production. For each HTTP request a 2-dimensional array was created in the size of dictionaries and HTTP requests. A 200x170x1 matrix was created to use CNN for each HTTP request. If the payload matches an entry in the dictionary, the label is set to 1 that is represented with white pixel in image; if it does not, it is set to 0 that is represented with black pixel in image. In figure 9, HTTP request matrix production process is presented.

urnal Pre-proof

id=2&nombre=Jam%F3n+1b%E9rico%27%3B+ DROP+TABLE+usuarios%3B+SELECT+*+FROM+ datos+ WHERE+nombre+LIKE+%27%25& precio=100&cantidad=43&B 1=A%F ladir+al-+carrito& modo=insertar&precio=8485&B 1=Pasar+por+caja

t

Variable and Values Filter

t

datalD Data Label 1 id=2 0 2 nombre=Jam+Ib%E9rico%27%3B+DROP+TABLE+...__ 1 3 precio=100 0 4 cantidad=43 0 m label

Dictionary Process

Figure 8

datalD#Label, dictionaryID#dictionaryFrequency, ..., dictionary! D#dictionaryFrequency 61043#0, 2544#2253, 3152#18, 3163#66,17899#1403,23313#1331, .... 30531#1423

t [tt i lee

* White points are Anomaly Payload * Black points are Normal Payload

200: Figure 9: HTTP request matrix process

The images created as given in Figure 9 are used CNN model input data for training. An image is created for each HTTP request. CNN based training model is presented in Figure 10.

conv >

pool2 hidden output

Anormal

Normal

i

Convolution: Ol

‘Convolution

Convolution

Subsample

Figure 10: CNN based training model

## 5. Results and

Discussion

In this study, to validate the proposed model, a system is developed to implement in experiments. The experiments were run under an environment with an Intel Core i7-6900 k, 4 DDR4 total 32 GB RAM, 1 CUDA-enabled NVIDIA TITAN XP graphics card, and Ubuntu 16.04. Python 3.6.3-64 bit and the Kares TensorFlow 1.8.0 library were used.

In table 1, experimental results on the data from CSIC2010v2 dataset are presented. Train and test data is randomly allocated between 70% and 30%. To find an effective way to transform
HTTP requests into representations, BoW based architecture and distinguished HTTP request

into variable=value were used and each variable and variable=value frequency for all anomaly and normal HTTP requests were calculated. In the experimental setup two different experiments, 200 and 400, were carried out for dataset and results are presented in table 1. Even if the experimental results are close to each other, slightly better results were obtained in 400 iterations. In 400 epoch CSIC2010v2 dataset’s average accuracy is 0.9684. Other indicator results are presented in Table 1. It seems that the BoW based architecture has a good capacity of representing characters in HTTP requests while retaining the information in the dataset.

Table1. Experimental results of CSIC201v2 datasets

Dataset Fl Precision Best Average FPR FNR Recall TNR TPR EPoch

Accuracy _ Accuracy csic2o10v2 2.2696 [0.9718 0.9644 0.9579 0.0400 0.0326 0.9674 0.9600 0.9674 200 8 2 F 0.9751 [0.9743 _ 0.9707 0.9684 0.0368 0.0240 [0.9759 0.9631 0.9759 400

A comparison of the proposed model in this study with previous studies is presented in Table 2. According to the comparison, proposed model has better accuracy results.

Table 2 Comparison with previous studies on literature

Study Technique Datasets Performance metric

Nguyen, H. T., et al, [25] NaiveBayes CSIC2010 Accuracy: 72,78% BayesNetwork Accuracy: 82,79% Decision Stump Accuracy: 74,73% RBFNetwork Accuracy: 72,46% Majority Voting Accuracy: 81% Hedge/Boosting Accuracy: 82,1% A-IDS Accuracy: 90,52% A-ExIDS Accuracy: 90,98%

Kozik, R., et al. [26] Regular expression CSIC2010 Accuracy: 94,46%

Epp, Nico, et al. [27] SVM CSIC2010v2 F1:82%

CSIC2012 F1:93 % Zhang, M., et al. [31] CNN CSIC2010 Accuracy: 96.49% Proposed CNN CSIC2010v2 Accuracy: 97,07% Fl: 97,51%

As stated in Table 1, in figure 11 best accuracy performance graph of CSIC2010v2 is presented. Training accuracy is and the best validation accuracy is 0.9707 for CSIC2010v2 dataset in 400 epochs as well.

Accuracy Performance

## 088 The

Best Accuracy =0.9707

086 — Trin — Validation

0 50 100 150 200 250 300 350 400
Epoch

Figure 11: Accuracy Performance of CSIC2010v2 datasets

In the proposed architecture, two outputs were used, to HTTP request classification, normal

and anomaly. Binary cross entropy is the best way for two output classifications. It is a
Sigmoid activation plus a Cross-Entropy loss. Unlike Softmax loss it is independent for each

class, meaning that the loss computed for every CNN output class is not affected by other component values. So binary cross entropy used_as a loss function. As optimization technique Stochastic Gradient Descent (SGD) is used, because SGD is much faster than the other algorithms. SGD is an iterative method for optimizing an objective function with suitable smoothness properties. It can be regarded as a stochastic approximation of gradient descent optimization, since it replaces the actual gradient calculated from the entire data set by an estimate thereof calculated from a randomly selected subset of the data.

In figure 12 loss performance graph of CSIC2010v2 is presented. The loss value of training

and validation are presented and the lowest loss value is 0.0993 for CSIC2010v2 dataset in 400 epochs as well.

Loss Performance

0301 — Train — Validation

Loss

‘The Lowest Loss = 0.0993

0.05

0.00

0 50 100 150 200 250 300 350 400
Epoch

Figure 12: Loss Performance of CSIC2010v2 datasets

Performance evaluation and measurement are important issues in machine learning.

Therefore, the AUC - ROC curve is used to evaluate the performance of a classification problem. ROC is a probability curve for different classes. A typical ROC curve has False Positive Rate (FPR) on the X-axis and True Positive Ratio (TPR) on the Y-axis. AUC-ROC curve is a performance measurement for classification problems at various thresholds settings. ROC is a probability curve and AUC represents the degree or measure of separability. The ROC curve is plotted with TPR against the FPR where TPR is on the Y-axis and FPR is on the x-axis. The ideal value for AUC is 1. In figure 13 for CSIC2010v2 AUC value is 0.9696.
This means that proposed architecture classification is successful enough for used dataset.

ROC curve

‘True positive rate

oo — Area of uhder Curye= 0.9696

00 02 oa 06 os 10
False positive,rate

Figure 13: ROC curve of CSIC2010v2 datasets

Results show that with a certain training, CNN has achieved satisfactory results in detecting

Web attacks and has a high detection rate while maintaining a low false positive rates.

## 6. Conclusion

In this study, Web attack detection architecture based on CNN deep learning algorithm is

introduced for anomaly detection in HTTP Web traffic. The most optimal architecture is proposed with parametric variables and value experiments and data analysis. The proposed architecture is implemented in the HTTP CSIC-2010v2 dataset with CNN algorithms. In proposed study, CNN-based detection architecture was developed to automatically extract patterns in HTTP.data. Normal and anomaly HTTP data classification are performed using
CNN. The CNN based architecture proposed in this paper classifies and extracts features that

could not be extracted in previous traditional machine learning anomaly detection studies using the conventional machine learning methods. Because traditional methods need to be extracted manually. The proposed method preprocesses data using a bag of words. Further research is also required to automatically find the optimal variable and value parameters for the CNN architecture. The Web-based intrusion detection architecture proposed in this paper has good accuracy, FPR, and TPR metrics. According to the metric results, the proposed architecture was found to be successful enough. Although the number and variety of methods such as CNN deep learning are sufficient for Web-based attack detection, the number and content of datasets are very limited. According to the results, the proposed architecture can be used to prevent Web applications from Web-based attacks. Future planned studies may include more attack datasets and consider multi-class classification techniques using proposed
CNN based classification architecture.

CRediT author statement

Adem Tekerek: Conceptualization, Methodology, Software, Data curation, Writing- Original draft preparation, Visualization, Investigation. Software, Validation, Writing- Reviewing and
Editing.

Declaration of interests

The authors declare that they have no known competing financial interests or personal relationships

that could have appeared to influence the work reported in this paper.

The authors declare the following financial interests/personal relationships which may be considered as potential competing interests:

Acknowledgment

This study is supported by NVIDIA Corporation. All experimental studies were performed on

a TITAN XP graphic card donated by NVIDIA. I would like to thank NVIDIA for support.

References

1. C. N. Verdouw, J. Wolfert, A. J. Beulens, and A. Rialland, “Virtualization of food supply chains with the internet of things,” Journal of Food Engineering, vol. 176, pp. 128- 136, 2016.

2. V. Shankar, A. Venkatesh, C. Hofacker, and P. Naik, “Mobile marketing in the retailing environment: current insights and future research avenues,” Journal of Interactive Marketing, vol. 24, no. 2, pp. 111-120, 2010.

3. E. Pantano, “Ubiquitous retailing innovative scenario: from the fixed point of sale to the flexible ubiquitous store,” Journal of Technology Management & Innovation, vol. 8, no. 2, pp. 84-92, 2013.

4. E. Pantano, and. C.-V. Priporas, “The effect of mobile retailing on consumers’ purchasing experiences: A dynamic perspective,” Computers in Human Behavior, vol. 61, pp. 548-555, 2016.

5. M. Friedewald and O. Raabe, “Ubiquitous computing: An overview of technology impacts,” Telematics and Informatics, vol. 28, no. 2, pp. 55— 65, 2011.

6. M. Armbrust, A. Fox, R. Griffith, A. D. Joseph, R. Katz, A. Konwinski, G. Lee, D. Patterson, A. Rabkin, I. Stoica et al., “A view of cloud computing,” Communications of the ACM, vol. 53, no. 4, pp. 50-58, 2010.

7. H. T. Dinh, C. Lee, D. Niyato, and P. Wang, “A survey of mobile cloud computing: architecture, applications, and approaches,” Wireless Communications and Mobile Computing, vol. 13, no. 18, pp. 1587-1611, 2013.

8. S. Marston, Z. Li, S. Bandyopadhyay, J. Zhang, and A. Ghalsasi, “Cloud computingaA~ Tthe business perspective,” Decision Support Systems, vol. 51, no. 1, pp. 176-189, 2011.

9. T. G. Booth and K. Andersson, “Elimination of DoS UDP reflection amplification bandwidth attacks, protecting TCP services,” in International Conference on Future Network Systems and Security. Springer, 2015, pp. 1-15.

10. L. B. A. Rabai, M. Jouini, A. B. Aissa, and A. Mili, “A cybersecurity model in cloud computing environments,” Journal of King Saud University-Computer and Information Sciences, vol. 25, no. 1, pp. 63—75, 2013.

11. I. A. Sumra, H. B. Hasbullah, and J.-l. B. AbManan, “Attacks on security goals (confidentiality, integrity, availability) in VANET: a survey,” in Vehicular Ad-Hoc Networks for Smart Cities. Springer, 2015, pp. 51-61.

12. Y. Cherdantseva, P. Burnap, A. Blyth, P. Eden, K. Jones, H. Soulsby, and K. Stoddart, “A review of cybersecurity risk assessment methods for SCADA systems,” Computers & Security, vol. 56, pp. 1-27, 2016.

13. W. G. Halfond, J. Viegas, and A. Orso, “A classification of SQL-injection attacks and countermeasures,” in Proceedings of the IEEE International Symposium on Secure Software Engineering, vol. 1. IEEE, 2006, pp. 13-15.

14. — R. Johari and P. Sharma, “A survey on web application vulnerabilities (SQLIA, XSS) exploitation and security engine for SQL injection,’ in International Conference on Communication Systems and Network Technologies (CSNT). IEEE, 2012, pp. 453-458.

15. P. Kumar and R. Pateriya, “A survey on SQL injection attacks, detection, and prevention techniques,” in Third International Conference on computing Communication & Networking Technologies (ICCCNT),. IEEE, 2012, pp. 1-5.

16. Hassan, M. M., Nipa, S. S., Akter, M., Haque, R«, Deepa, F. N., Rahman, M., ... & Sharif, M. H. (2018). Broken authentication and session management vulnerability: A case study of Web application. International Journal..of. Simulation Systems, Science & Technology, 19(2), 6-1.

17. TT. O. W. A. S. The project, “OWASP Top Ten 2013 Project,” 2013. [Online]. Available: https://www.owasp.org/index.php/Top_10_2013-Top_10

## 18. Csic 2010 Http

Dataset, http://www .isi.csic.es/dataset/. Access Time : 30.08.2020 19. I. C. Torrano-Gimenez, A. Perez-Villegas, G. A. Marafion et al., “An anomaly-based approach for intrusion detection in web traffic,” Journal of Information Assurance and Security, vol. 5, no. 4, pp. 446-454, 2010.

20. Tekerek, A., & Bay, On F. Design and Implementation of an Artificial Intelligence- Based Web Application Firewall Model, Neural Network World, vol. 29 no. 4, pp. 189-206, 2019.

21. B. A. Tama, M. Comuzzi, and K.-H. Rhee, “TSE-IDS: A two-stage classifier ensemble for intelligent anomaly-based intrusion detection system,” IEEE Access, vol. 7, pp. 94 497-94 507, 2019.

22. C. Torrano-Gimenez, A. Perez-Villegas, G. A. Marafién et al., “An anomaly-based approach for intrusion detection in web traffic,” Journal of Information Assurance and Security, vol..5, no. 4, pp. 446-454, 2010.

23. H. T. Nguyen, C. Torrano-Gimenez, G. Alvarez, S. Petrovi’c, and K. Franke, “Application of the generic feature selection measure in detection of web attacks,” in Computational Intelligence in Security for Information Systems. Springer, 2011, pp. 25—32. 24. H. T. Nguyen, K. Franke, and S. Petrovi’c, “Reliability in a feature selection process for intrusion detection,” in Reliable Knowledge Discovery. Springer, 2012, pp. 203-218.

25. H. T. Nguyen and K. Franke, “Adaptive intrusion detection system via online machine learning,” in 12th International Conference on Hybrid Intelligent Systems (HIS). IEEE, 2012, pp. 271-277.

26. Kozik, R., Choras, M., Renk, R., & Hotubowicz, W., “Modelling HTTP requests with regular expressions for detection of cyber attacks targeted at web applications”. In International Joint Conference SOCO’ 14-CISIS’ 14-ICEUTE’ 14, 2014, pp. 527-535.

27. N. Epp, R. Funk, C. Cappo, and S. Lorenzo-Paraguay, “Anomaly-based web application firewall using HTTP-specific features and one-class svm,” in Workshop Regional de Seguranga da Informagao e de Sistemas Computacionais, 2017.

28. Tian, Z., Luo, C., Qiu, J., Du, X., & Guizani, M. (2019). A distributed deep learning system for Web attack detection on edge devices. IEEE Transactions on Industrial
Informatics.

29. Luo, C., Su, S., Sun, Y., Tan, Q., Han, M., & Tian, Z. A convolution-based System for
Malicious URLs Detection.

30. Jin, X., Cui, B., Yang, J., & Cheng, Z. (2017, November). Payload-based web attack detection using deep neural networks. In International Conference on Broadband and Wireless Computing, Communication and Applications (pp. 482-488). Springer, Cham.

31. Zhang, M., Xu, B., Bai, S., Lu, S., & Lin, Z. (2017, November). A deep learning method to detect web attacks using a specially designed CNN. In International Conference on Neural Information Processing (pp. 828-836). Springer, Cham.

32. Wang, J., Zhou, Z., & Chen, J. (2018, February). Evaluating CNN and LSTM for web attack detection. In Proceedings of the 2018 10th International Conference on Machine Learning and Computing (pp. 283-287).

33. Y. LeCun et al., “Handwritten digit recognition with a back-propagation network,” in Advances in neural information processing systems, 1990, pp. 396-404.

34. Y. LeCun, L. Bottou, Y. Bengio, and P. Haffner, “Gradient-based learning applied to document recognition,” Proc. IEEE, vol. 86, no. 11, pp. 2278-2324, 1998.

35. Mandal, J. K., & Bhattacharya, D. (Eds.). (2019). Emerging Technology in Modelling and Graphics: Proceedings of IEM Graph 2018 (Vol. 937). Springer.

36. Learn how to create better models and predictions using data preprocessing, “Data preprocessing in detail? [Online]. Available: https://developer.ibm.com/technologies/analytics/articles/data-preprocessing-in-detail, 2019.

Biographical Sketch

Adem TEKEREK: He is a Doctor Instructor at Gazi University, Department of Information Technology. He graduated from Faculty of Technical Education, Electronics and Computer Education Department in 2007. He graduated from MSc program of Informatics Institute in 2010. His master thesis is about Content Management Systems. He graduated from PhD program of Informatics Institute in 2016. His PhD thesis is about Web Application Firewall-algorithms. He has published 24 papers on computer sciences. His research is data mining, machine learning and their applications especially on information security.
