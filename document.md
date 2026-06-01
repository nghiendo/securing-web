# Securing web applications against XSS and SQLi attacks using a novel deep learning approach

**Jaydeep R. Tadhani<sup>1</sup>, Vipul Vekariya<sup>2*</sup>, Vishal Sorathiya<sup>2</sup>, Samah Alshathri<sup>3</sup>, Walid El-Shafai<sup>4,5</sup>**

<sup>1</sup> Gujarat Technological University, Ahmedabad, Gujarat, India.  
<sup>2</sup> Parul Institute of Engineering and Technology, Parul University, Vadodara, Gujarat, India.  
<sup>3</sup> Department of Information Technology, College of Computer and Information Sciences, Princess Nourah bint Abdulrahman University, Riyadh, Saudi Arabia.  
<sup>4</sup> Security Engineering Lab, Computer Science Department, Prince Sultan University, Riyadh, Saudi Arabia.  
<sup>5</sup> Department of Electronics and Electrical Communications Engineering, Faculty of Electronic Engineering, Menoufia University, Menouf 32952, Egypt.

*Corresponding author:* `vekariya.vipul@gmail.com`

**Source article:** *Scientific Reports* (2024) 14:1803  
**DOI:** `10.1038/s41598-023-48845-4`

## Abstract

Modern web application development involves handling enormous amounts of sensitive and consequential data. Security is, therefore, a crucial component of developing web applications. A web application's security is concerned with safeguarding the data it processes. The web application framework must have safeguards to stop and find application vulnerabilities. Among all web application attacks, SQL injection and XSS attacks are common, which may lead to severe damage to web application data or web functionalities.

Currently, there are many solutions provided by various studies for SQLi and XSS attack detection, but most of the work shown has used either SQL/XSS payload-based detection or HTTP request-based detection. Few solutions available can detect SQLi and XSS attacks, but these methods provide very high false positive rates, and the accuracy of these models can further be improved.

We proposed a novel approach for securing web applications from both cross-site scripting attacks and SQL injection attacks using decoding and standardization of SQL and XSS payloads and HTTP requests and trained our model using hybrid deep learning networks. The proposed hybrid DL model combines the strengths of CNNs in extracting features from input data and LSTMs in capturing temporal dependencies in sequential data. The soundness of our approach lies in the use of deep learning techniques that can identify subtle patterns in the data that traditional machine learning-based methods might miss.

We have created a testbed dataset of normal and SQLi/XSS HTTP requests and evaluated the performance of our model on this dataset. We have also trained and evaluated the proposed model on the benchmark dataset HTTP CSIC 2010 and another SQL/XSS payload dataset. The experimental findings show that our proposed approach effectively identifies these attacks with high accuracy and a low percentage of false positives. Additionally, our model performed better than traditional machine learning-based methods. This approach can be applied to various network security applications such as intrusion detection systems and web application firewalls. Using our model, we achieved an accuracy of 99.84%, 99.23% and 99.77% on the SQLi-XSS Payload dataset, Testbed dataset and HTTP CSIC 2010 dataset, respectively.

## Introduction

Modern web-based and cloud-based applications have become the primary way individuals access digital services. However, they also present a significant security concern. Vulnerabilities in coding, weaknesses, and the leakage of sensitive data can all be exploited by cybercriminals. A report by McAfee in 2021 estimated the cost of cybercrime to be over $1400 billion in 2020. In another report by SonicWall, they showed ransomware attacks, phishing attacks, file-less attacks and encrypted malware attacks happened 91%, 76%, 39%, and 66%, respectively. Therefore, security experts must create tools that detect and prevent such attacks. They also design new web-based structures that decrease the opportunity for web-based attacks. Eavesdropping and poisoning attacks are also severe and may cause confidential information leakage or inaccessible data.

The rapid development of internet usage led to a significant increase in web applications, which are crucial for companies to offer their services. These applications heavily rely on databases that store and transmit the requested data to users. These databases are often targeted with attacks, the most common being cross-site scripting (XSS) and SQL injection. SQLi attacks exploit database security vulnerabilities by injecting malicious code into database queries, granting access to data and allowing modification of it.

XSS attacks function similarly, but the malicious JavaScript code is inserted into web applications and websites, redirecting users to malicious websites. By analyzing massive amounts of data and finding patterns that may point to an attack, deep learning is a potent machine learning approach used to identify web application threats. In intrusion detection systems, deep learning is frequently used to detect web application threats. These systems use deep learning algorithms to examine network traffic for odd patterns or abnormalities that might point to an attack. Another use case is in web application firewalls, which use deep learning algorithms to analyze and classify web traffic to identify and block malicious requests. Deep learning techniques have also been applied to detect cross-site scripting attacks and SQL injection by analyzing server logs and identifying patterns that may indicate an attack.

### Various web application attacks

- **SQL injection:** By inserting malicious SQL code into a web application, an attacker can access a database without authorization and potentially steal sensitive data.
- **XSS attack:** In this attack, by injecting malicious code into a web page to be viewed by other users, this malicious code can then be executed by the browser, potentially stealing sensitive user information or performing other malicious actions.
- **Cross-site request forgery:** This kind of attack can cause a user to perform unintended activities on a website, including changing a password or making a purchase.
- **File inclusion vulnerabilities:** Two file inclusion vulnerabilities exist: local file inclusion (LFI) and remote file inclusion (RFI). Unlike RFI, which enables attackers to include and execute distant files, LFI only permits access to local files on the server.
- **Distributed denial of service (DDoS):** By overwhelming a website with traffic from numerous sources, this attack prevents legitimate people from accessing it.
- **Unvalidated inputs:** This vulnerability allows an attacker to input arbitrary data into a web application, potentially allowing them to bypass security controls or gain unauthorized access.
- **Malicious file execution:** It allows an attacker to upload a malicious file to a website, which can then be executed by the server, potentially giving the attacker access to sensitive information.
- **Cookie poisoning:** This attack occurs when an attacker modifies a cookie, potentially allowing them to gain unauthorized access to a website.
- **Weak session IDs:** In this vulnerability, the attacker can use various methods and techniques to predict or guess a user's session ID, potentially allowing them to take over that user's session.
- **Clickjacking:** This attack tricks a user into clicking on a link or button, which can perform an action they did not intend, such as making a purchase or transferring funds.
- **Phishing:** This attack uses social engineering techniques to trick users into providing personal information or login credentials.
- **Insecure cryptographic storage:** This type of vulnerability occurs when sensitive information is not encrypted correctly, potentially allowing an attacker to access it.
- **Insufficient transport layer protection:** This type of vulnerability occurs when data is transmitted over an insecure network, potentially allowing an attacker to intercept and view sensitive information.

### SQL injection

A type of cyberattack known as SQL injection attacks web applications by inserting malicious database code into a website's input fields to obtain access to the back-end database. SQL injection can be used for stealing sensitive data such as user IDs or passwords, personal information, and financial information.

Different kinds of SQLi attacks include:

- **Union-based SQL injection:** The `UNION` operator combines the output of multiple SQL statements to access sensitive data.
- **Boolean-based SQL injection:** This method uses true or false statements to determine the database schema and gain access to sensitive data.
- **Time-based SQL injection:** This method delays the execution of SQL statements to extract information from the database.
- **Stacked queries SQL injection:** This method uses multiple SQL statements separated by semicolons to extract data from the database.
- **Blind SQL injection:** This method does not rely on error messages. Instead, it uses the time delay in the web page's response to extract sensitive information from a database.
- **Error-based SQL injection:** This method is based on error messages generated by the database to extract information about the database structure and sensitive data.

To prevent SQL injection attacks, prepared statements, parameterized queries, and validated user input-like methods are used by developers. It is also necessary to secure the database by implementing proper authentication, access control, and encryption. The primary cause of SQLIAs and other security risks is developers' lack of prior consideration of structured security techniques and a flexible, workable policy framework for mitigating risks.

### Challenges in SQLi attack detection

- Effective input validation can be challenging because attackers can circumvent filters by encoding payloads, exploiting comments, and utilizing other obfuscation techniques.
- Compared to regular SQL injection attacks, blind SQL injection attacks are more challenging to identify and counter.
- Many web-based applications are constructed on outdated codebases that might not have been security-conscious when they were first created. Finding and resolving SQL injection vulnerabilities in these systems can be difficult and time-consuming.

### XSS attack

A cross-site scripting attack is a web application vulnerability that allows attackers to inject malicious code into a web page that other users can view. This attack can steal sensitive information like session IDs and cookies, redirect users onto malicious sites, or perform other malicious actions.

Several types of XSS attacks are discussed in the paper:

- **Stored XSS:** The malicious code is kept on the server and run each time a user accesses the compromised web page.
- **Reflected XSS:** The attacker injects malicious code via a URL parameter reflected to the user.
- **DOM-based XSS:** A web page's document object model is targeted by injecting malicious script for the browser to run.
- **Blind XSS:** The attacker cannot see the results of the injected code, but the victim's browser still executes the injected code.
- **Persistent attacks of XSS:** The attack interacts with web pages and affects the server's databases through stored malicious script.
- **Non-persistent attacks of XSS:** The attack is reflective because the web server responds by reflecting the malicious input in its response.

> **Figure 1.** Different types of cross-site scripting attacks.

### Challenges in XSS attack detection

- XSS assaults can be reflected, stored, or DOM-based, among other types. Multifaceted protection solutions are needed to defend against these attack vectors.
- Understanding the context in which user inputs are used is essential to accurately identifying and combating XSS attacks.
- Multiple origin material on a web page makes XSS assaults more likely to be complicated. Safeguarding security in these situations, particularly when utilizing Cross-Origin Resource Sharing (CORS), necessitates meticulous configuration.

As discussed, many different tactics are used in SQL injection and XSS attacks. We have reviewed various research works done in this area. Existing studies often address either SQLi or XSS, but not both. This creates a need to develop a detection approach that can detect XSS and SQLi attacks with high accuracy and low false positive rates.

In contrast to the conventional utilization of convolutional neural networks (CNN) and long short-term memory (LSTM) models, our approach involves the development of customized feature extraction methodologies using decoding and standardization of SQL-XSS payload and tokenization and standardization of HTTP requests specifically geared to address the unique attributes associated with SQL injection and cross-site scripting attacks.

The contribution of this research can be summarized as follows:

- Developed an approach for the detection of SQL as well as XSS attacks by decoding and standardizing SQL/XSS payloads or tokenizing HTTP requests.
- Utilized CNN and LSTM models in the proposed feature extraction and training approach.
- Created a testbed dataset of normal and malicious HTTP requests using the Burp Suite extension Burp Logger.
- Tested the proposed model with the benchmark dataset HTTP CSIC 2010, SQL/XSS payloads, and the testbed dataset and achieved high accuracy with low false positive rates.
- Demonstrated that the model can detect all types of SQL injection and XSS attacks.

The paper is organized as follows. A review of relevant studies is described in the next section. The details of the dataset used in the experimental analysis are described in the dataset section. The proposed system description is presented in the proposed approach section. Evaluation study results and performance comparison are shown in the evaluation section. Conclusion and future scope of work are given in the conclusions section.

## Review of relevant studies

Several methods can be used to identify SQL injection attacks, including regular expression matching and ML-based models like Support Vector Machine, Naive Bayes, Random Forest, and Decision Tree. Regular expression matching is widely used among these methods due to its high accuracy rate and fast recognition speed. SQL injection attacks have been a consistent focus of network security research and are ranked among the top risks to network applications by OWASP.

Standardizing SQL query statements, which unifies query parameter values, SQL keywords, and symbols, has been utilized as a common preprocessing technique. One downside of this method is that it cannot be applied directly to URLs. SQL injection statements in production environments are complex and varied, making it difficult to standardize them directly. Preprocessing data through word frequency statistics based on query sentence segmentation can result in a loss of sentence information and affect the performance of subsequent classification.

Counting special characters, words, and statements is a more practical approach to selecting features. Combined with traditional machine learning methods such as Naive Bayes, Random Forest, Decision Tree, Gradient Boosting and Support Vector Machine, it can be used for classification and recognition. Other methods such as regular expression, user behavior and expectation criteria, hidden Markov model and database table expansion are also used for detecting SQL injection attacks, but all have limitations.

Another method that has been used to detect SQL injection attacks is using a convolutional neural network. CNN has been applied for detecting SQL injection attacks in web applications and database servers by analyzing massive web server and database logs and web HTTP requests. The results of this approach have shown high accuracy and effectiveness.

The review in the source paper highlights the following representative results:

- Nofal et al. proposed a Fuzzy C-Means and Adaptive Neuro-Fuzzy Inference System method and achieved 98.4% accuracy on a testbed dataset.
- Li et al. used LSTM networks for detecting SQLi attacks on intelligent transportation systems and reported 91.53% accuracy.
- Abaimov and Bianchi used a CNN for XSS and SQLi attacks and reported 95.7% accuracy for SQL injection detection and 90.2% for XSS detection.
- Durai et al. presented an ontology-based vulnerabilities model and achieved 92.3% for XSS and 91.05% for SQLi.
- Luo et al. used CNNs and reported 98.5% accuracy for SQL injection detection.
- Krishnan et al. presented a DL-based method for XSS attacks and achieved 99.59%.
- Alaoui developed DeepWAF using LSTM and Word2Vec embedding on HTTP CSIC and reported 95.2% accuracy.
- Liu et al. proposed GraphXSS and reported 99.6% accuracy for XSS detection.
- Zhang et al. presented a multi-hidden DNN and claimed 96% accuracy.
- Lodha et al. used BERT with 41,770 payloads and reported 99.9% accuracy.
- Dawadi et al. presented an LSTM-based WAF and achieved 97.57% for DDoS and 89.34% for SQLi/XSS detection.

### Table 1. Comparative summary of relevant study

| Author | Methods | Dataset | Accuracy | Remarks |
| --- | --- | --- | --- | --- |
| Deva Priyaa et al. | SVM | Own testbed | 95.67 | Benchmark dataset not used; accuracy can be further improved with DL methods |
| Nofal et al. | ANFIS-FCM | Testbed | 98.8 | Only testbed data was used; this method can be used only for SQLi attack detection |
| Li et al. | LSTM | Testbed | 91.53 | No benchmark dataset was used; detects only SQLi attacks |
| Abaimov and Bianchi | CNN | GitHub payload data | 95.7 SQLi / 90.2 XSS | Accuracy can be improved |
| Durai et al. | Ontology-based rule generation | OWASP, NVD | 91.05 SQLi / 92.3 XSS | Accuracy can be further improved with DL methods |
| Luo et al. | CNN | KDD99, UNSW-NB15, HTTP CSIC 2010 | 98.5 | The method only detects SQLi attacks |
| Krishnan et al. | Ensemble learning | GitHub repository | 99.59 | Extracted JavaScript keywords cannot be used for SQLi attack detection |
| Alaoui | LSTM + Word2Vec | HTTP CSIC 2010 | 95.2 | Query standardization not done; blind SQLi not detected |
| Liu et al. | Graph CNN + GCN | XSS payload dataset | 99.6 | Not suitable for webpages with JavaScript and HTML code |
| Zhang et al. | DNN | Kaggle XSS dataset | 96 | The method only detects XSS attacks |
| Hackett et al. | BERT | HTTP CSIC, FWAF and HttpParams | 99.9 | Stored XSS and blind SQLi cannot be detected |
| Lodha et al. | BERT | SQLi payload dataset | 99.9 | Detects only SQLi attacks |
| Dawadi et al. | LSTM | ISCX, CISC, and CICDDoS | 97.57 DDoS / 89.34 SQL/XSS | Other DL methods can lead to performance enhancement |

## Dataset

Our approach for SQL injection and XSS detection using a CNN-LSTM hybrid model utilizes the strengths of both CNN and LSTM models to detect and prevent these types of web attacks effectively. The approach starts by preprocessing the input data, which includes decoding, tokenization, and generalization techniques. The preprocessed data is then fed into the CNN model for feature extraction, and the extracted features are used for training the LSTM model for detection.

The LSTM model is trained using a dataset of SQL injection and XSS payloads, which is collected from different sources such as OWASP and the National Vulnerability Database, and we have also created a dataset using Burp Suite and DVWA. We have also used a payload dataset by combining SQL and XSS payloads and the benchmark dataset HTTP CSIC 2010.

### HTTP CSIC 2010

This dataset was developed at CSIC and contains thousands of automatic web-based requests for normal and attack queries. The traffic was generated by sending regular and malicious requests on an e-commerce web application. This dataset considers three types of malicious requests: static, dynamic and unintentional illegal requests. Tools like W3AF and Paros have been used to generate attack requests. Buffer overflow, SQL injection, CRLF injection, XSS, parameter tampering, server-side and information-gathering types of attack requests are included in this dataset. It comprises more than 61,000 requests, out of which 36,000 requests were standard requests and the rest malicious requests.

> **Figure 2.** Sample HTTP GET request of malicious SQL query of HTTP CSIC 2010 dataset.

### SQLi-XSS payload dataset

This dataset is publicly available on Kaggle for research. It contains various payloads of normal SQL queries and attack-based SQL queries. It contains over 100,000 queries labeled `0` and `1` for normal and attack-based payloads. For creating a dataset, the paper also used the XSS payload dataset from GitHub, which contains around 13,000 normal and attack payloads of XSS attack.

> **Figure 3.** t-SNE visualization of SQLi-XSS payload dataset.

### Testbed dataset

For the creation of the testbed dataset, the workflow was:

1. Launch Damn Vulnerable Web Application and the buggy Web Application.
2. Use Firefox with a local proxy and generate requests for all kinds of SQLi and XSS attacks.
3. Generate normal HTTP requests as well.
4. Intercept traffic using Burp Suite and collect all requests using the Burp Logger extension.
5. Label the HTTP requests as `attack` or `normal`.

Using this approach, 11,350 HTTP requests were collected, including SQL injection and XSS attack types. Of the 11,350 requests, 4,537 were labeled normal, and the remaining were identified as attacks. This testbed dataset was curated to evaluate the efficacy of the technique and serves as a dependable baseline for assessing the success of the methodology.

> **Figure 4.** Step-wise process of testbed dataset creation of SQLi/XSS request.

### Table 2. Features included in the testbed dataset

| Feature | Description |
| --- | --- |
| Method | The HTTP method used in the request (`GET`, `POST`, etc.) |
| Path | The path part of the request URL, which indicates the resource endpoint |
| Query | The query string part of the URL including additional parameters |
| Paramcount | The number of parameters included in the request |
| Status | The HTTP status code returned in the response |
| Length | The length of the response content in bytes, indicating the size of the response data |

Two characteristics, namely `time stamp` and `Tool`, were removed due to their ubiquity and perceived lack of significance.

## Proposed approach

This section provides a detailed summary of the proposed system developed using deep neural networks like CNN and LSTM. The proposed method for detecting XSS attacks and SQL injection attacks using deep learning primarily utilizes text classification techniques.

The input data is first preprocessed through decoding, generalization, query standardization and tokenization. The Word2Vec model is then used to extract features from the input data. These features are then fed into a CNN-LSTM model to train and classify XSS and standard samples.

> **Figure 5.** Proposed model for the attack detection.

### Decoding

Attackers may use encoding techniques like URL encoding, HTML entity encoding, hex encoding, Unicode encoding, etc., to avoid traditional filtration or validation. As a result, this study used a decoder for evaluating repeatedly and returning all input data encoding alternatives to their original form. In this phase, hyperlinks are simplified using numbers.

Once the decoded data has been generalized, the following steps are taken to lessen the disturbance of irrelevant and redundant information:

- Replace several URLs in the input data with `https:/website`.
- Use `0` instead of raw numbers in the data.
- Use `param string` instead of the original string as a functional input.
- Remove extra unique qualities including control and blank characters.

> **Figure 6.** Example of decoding of HTTP request URL with SQL query.

### Tokenization and standardization

In the next step, tokenization is applied to input data based on features of different scripting languages. Tokenization is used as preprocessing for XSS attack detection in which starting and ending labels, Windows event names and function names are identified, and then unique tokens are assigned. Each token is checked against the vocabulary list. If the token is found, it is considered valid; otherwise, it is replaced with a predefined delimiter.

For SQL queries, the standardization technique discussed above is used for the standardization of each element of SQL queries.

> **Figure 7.** Standardization process of SQL query.

### Vectorization

After tokenization and standardization, the paper uses Word2Vec for word embedding. For Word2Vec, the first primary step is vocabulary creation, which consists of the most used common words from the tokenized data. Then a neural network is used for calculating the probability of a word appearing based on its context with the help of neighboring words. In the next phase, vector embedding is done using the neural network, which maps with the vocabulary.

### Deep learning model

The paper uses two deep learning models, CNN and LSTM.

#### Convolutional neural network (CNN)

The convolutional layer performs convolutions utilizing multiple kernels to extract features from the input data. Each kernel contains trainable weight coefficients, and a bias term can be included to give the network more adaptability. A set of feature maps from the convolutional layer's output is sent to additional neural network layers for more processing.

ReLU is used as an activation function in convolution operations due to two main qualities: prevention of gradient disappearance and increasing the speed of the training process.

```text
f(x) = max(0, x)    (1)
```

After ReLU, a max-pooling function is used. Through down-sampling duplicate data, the pooling layer in a CNN seeks to identify invariances and streamline the network. The neurons inside the fully connected layer exhibit complete connection with all neurons in both the preceding and subsequent layers.

```text
yi = CNN(xi)        (2)
```

In Eq. (2), the input vector `xi` represents the initial input to the CNN network, along with its corresponding class label. The variable `yi` represents the output of the CNN that is intended to be sent as input to the subsequent LSTM network.

> **Figure 8.** CNN architecture.

#### LSTM

To overcome the problems of vanishing and exploding gradients, LSTM, an improved variation of recurrent neural network architecture, was developed. Traditional RNNs cannot handle long-term dependencies as well as LSTMs can. A memory block comprises one or more memory cells and acts as a sophisticated processing unit in an LSTM. These memory cells are essential for aiding in the storage and retrieval of knowledge.

The input and output gates are two multiplicative gates included in the memory block. The input gate controls the selective acceptance or rejection of the input flow of memory cell activation. The output gate controls the decision-making procedure regarding transmitting or discarding the memory cell's output state to other nodes.

The operation of the LSTM, as summarized from the paper, is:

1. Determine what specific information will be discarded from the cell state through the forget gate.
2. Decide what fresh data will be added through the input gate and candidate values.
3. Update the previous cell state into the current cell state.
4. Produce output by filtering the updated cell state through the output gate.

> **Figure 9.** Proposed hybrid model architecture with CNN and LSTM.

### Table 3. Structure of proposed model

| Layer (type) | Output shape | Parameters | Filters | Pool-size |
| --- | --- | --- | --- | --- |
| Input layer | `[(None, 1000)]` | 0 |  |  |
| Embedding | `(None, 1000, 70)` | 4900 |  |  |
| Conv1D | `(None, 1000, 32)` | 6752 | 32 |  |
| MaxPooling1D | `(None, 500, 32)` | 0 |  | 2 |
| Conv1D | `(None, 500, 64)` | 6208 | 64 |  |
| MaxPooling1D | `(None, 250, 64)` | 0 |  | 2 |
| Conv1D | `(None, 250, 128)` | 24,704 | 128 |  |
| MaxPooling1D | `(None, 125, 128)` | 0 |  | 2 |
| Flatten | `(None, 16,000)` | 0 |  |  |
| LSTM | `(None, 64)` | 34,560 |  |  |
| Dense | `(None, 512)` | 8,225,280 |  |  |
| Dropout | `(None, 512)` | 0 |  |  |
| Dense | `(None, 64)` | 32,832 |  |  |
| Dense | `(None, 1)` | 65 |  |  |

### Table 4. Parameter settings of the proposed model

| Hyper parameter | Value |
| --- | --- |
| Convolution filters | 128 |
| Kernel size of the filter | 4 |
| Fully connected layer | 64 |
| Activation function | ReLU |
| Classification function | Sigmoid |
| Optimizer | Adam |
| Epochs | 200 / 50 |

### Table 5. Experiment environment setup

| Hardware/software | Version/environment |
| --- | --- |
| Operating system | POSIX |
| CPU | Intel Xeon Gold 6145 |
| Platform architecture | 64bit / ELF |
| Memory | 96 GB |
| ROM | 16 TB |
| Graphic card | 16 GB NVIDIA QUADRO RTX 5000 |
| Development environment | Jupyter Notebook V3.6 |
| Matplotlib | 3.2.0 |
| NumPy | 3.1.1 |
| Pandas | 1.01 |
| Scikit-learn | 0.22.1 |
| Keras | 2.13.1 |
| TensorFlow | 2.13 |

## Evaluation metrics and analysis of result

This section lists evaluation metrics used during the study and then discusses the result analysis.

### Evaluation metrics used in the study

Any machine learning or deep learning model's performance can be evaluated using evaluation metrics, a crucial step in model-building. The type of problem being solved and the objectives of the specific application determine the assessment metric to be used.

Typical evaluation metrics used in the paper are:

- **Accuracy:** Percentage of accurate predictions made by the model.

```text
Accuracy = (TP + TN) / (TP + TN + FN + FP)    (3)
```

- **Precision (sensitivity):** Proportion of accurately recognized real positives.

```text
Precision = TP / (TP + FP)                    (4)
```

- **Recall (specificity in the extracted text):** Proportion of positive examples accurately expected to be positive.

```text
Recall = TP / (TP + FN)                       (5)
```

- **F1 score:** Harmonic mean of recall and precision.

```text
F1 = 2 * (Precision * Recall) / (Precision + Recall)    (6)
```

### Analysis and discussion of result

This section thoroughly analyzes the outcomes derived from the proposed methodology within the framework of three separate datasets: the own testbed dataset, SQL/XSS Payload dataset, and HTTP CSIC 2010 dataset. These datasets were utilized to assess the efficacy of the methodology in comparison to two widely recognized deep learning methodologies, namely convolutional neural networks and long short-term memory networks.

Figures 10 and 11 show the HTTP CSIC 2010 fraudulent request detection success. After 50 epochs of training, the model achieves 99.77% accuracy. This result shows the model's ability to identify legitimate and fraudulent dataset requests. The convergence of the model and the decrease of the loss function to `0.0001` demonstrate its ability to capture web application assault patterns and features.

The accuracy of the model on the SQLi-XSS Payload dataset was 99.84%. This demonstrates the efficacy of the model in identifying and detecting harmful payloads. The accomplishment is demonstrated by the decrease in losses to `0.01`, as depicted in Figs. 12 and 13.

Additionally, the model exhibited a 99.23% accuracy rate when tested on the testbed dataset, showcasing its proficiency in classifying diverse attack scenarios. The loss measurements depicted in Figs. 14 and 15 provide insights into the learning capacity of the model.

After 75 epochs, the paper observed overfitting concerns in the testbed dataset across 200 epochs. The Adam optimizer was employed, and epoch-wise average time for the payload and testbed data was `206.02 s` and `88.70 s`, respectively. Figures 16, 17, and 18 depict the precision, recall, and F1 score for the three datasets and a comparison with the CNN and LSTM models.

The proposed method identified assaults with 98.8% precision and low false positives. The technique had a 99.15% recall rate, indicating its ability to capture most strikes. The method's precision-recall balance was shown by its 98.97% F1-score. The paper concludes that the proposed model gives good results in terms of precision, recall and F1 score as compared to CNN and LSTM models in all three datasets.

> **Figure 10.** Proposed model accuracy (CSIC 2010 dataset).  
> **Figure 11.** Proposed model loss (CSIC 2010 dataset).  
> **Figure 12.** Proposed model accuracy (SQLi-XSS payload dataset).  
> **Figure 13.** Proposed model loss (SQLi-XSS payload dataset).  
> **Figure 14.** Proposed model accuracy (own testbed dataset).  
> **Figure 15.** Proposed model loss (own testbed dataset).  
> **Figure 16.** Comparative analysis of metrics on the HTTP CSIC 2010 dataset.  
> **Figure 17.** Comparative analysis of metrics on the SQLi-XSS payload dataset.  
> **Figure 18.** Comparative analysis of metrics on the testbed dataset.

### Table 6. Performance comparisons

| Model | Accuracy | Precision | Recall | F-score |
| --- | ---: | ---: | ---: | ---: |
| AE-LSTM | 87.26 | 81.22 | 89.7 | 81.96 |
| CNN | 99.5 | 98.98 | 1 | 99.49 |
| LSTM | 98.69 | 99.85 | 95.69 | 97.82 |
| Neural Network | 95 | - | - | - |
| CNN | 97.07 | - | - | 97.51 |
| SQLNN | 96.16 | 97.28 | 92.23 | 94.68 |
| Proposed | 99.84 | 99.76 | 99.88 | 99.82 |

## Conclusions

In conclusion, the paper identifies the problem of detecting all kinds of SQLi and XSS attacks using a single model and shows that securing web applications against XSS and SQL injection attacks using a hybrid combination of CNN and LSTM approaches has demonstrated promising results. This method effectively detects and categorizes security threats in real time by utilizing the strengths of both the CNN and LSTM models.

The authors created a testbed dataset using Burp and evaluated the proposed model with three datasets. The model provided high accuracy and very low false positive rates in all the experiments. The model achieved:

- `99.77%` accuracy with the HTTP CSIC 2010 dataset
- `99.84%` accuracy with the SQLi/XSS Payload dataset
- `99.23%` accuracy with the testbed dataset

Future studies may look into other architectures and methods for fusing CNN and LSTM models to enhance precision and resilience. Incorporating additional forms of data, such as network metadata, may offer valuable data for identifying security issues. Extending the models to other security-related activities, such as identifying malicious URLs, phishing attempts, or botnet attacks, is another subject for future research. The authors also note that other scaling and normalization methods may reduce model training time.

## Data availability

The datasets used and analyzed during the current study are available from the corresponding author upon reasonable request.

**Received:** 23 August 2023  
**Accepted:** 30 November 2023

## References

1. McAfee. "2021 Threat Predictions Report" [Online]. https://www.mcafee.com/blogs/other-blogs/mcafee-labs/2021-threat-predictions-report/ (2021).
2. SonicWall Cyber Threat Report [Online]. https://www.sonicwall.com/medialibrary/en/white-paper/2023-cyber-threat-report.pdf (2023).
3. Bararia, A. and Choudhary, M. V. Systematic review of common web-application vulnerabilities. *Int. J. Sci. Res. Eng. Manag.* 7, 12 (2023).
4. Yu, J., Lu, L., Chen, Y., Zhu, Y. and Kong, L. An indirect eavesdropping attack of keystrokes on touch screen through acoustic sensing. *IEEE Trans. Mob. Comput.* 20(2), 5309-5316 (2021).
5. Qiao, F., Li, Z. and Kong, Y. A privacy-aware and incremental defense method against GAN-based poisoning attack. *IEEE Transaction on Computer Society System* (2023).
6. Li, B., Zhou, X., Ning, Z., Guan, X. and Yiu, K.-F.C. Dynamic event-triggered security control for networked control systems with cyber-attacks: A model predictive control approach. *Inf. Sci.* 612, 384-398 (2022).
7. Varshney, K. and Ujjwal, R. L. L. Literature survey on SQL injection detection and prevention techniques. *J. Stat. Manag. Syst.* 22, 257-269 (2019).
8. Guo, Y., Zhang, C., Wang, C. and Jia, X. Towards public verifiable and forward-privacy encrypted search by using blockchain. *IEEE Transaction on Dependable Security Computing* (2022).
9. Alom, M. Z. and Taha, T. M. Network intrusion detection for cyber security using unsupervised deep learning approaches. *Proceedings* 2017 (2017).
10. Ito, M. and Iyatomi, H. Web Application Firewall Using Character-Level Convolutional Neural Network. Vol. 14, 103-106 (2018).
11. Mehta, D. et al. SQLIML: A comprehensive analysis for SQL injection detection using multiple supervised and unsupervised learning schemes. *SN Comput. Sci.* 4(3), 281 (2023).
12. Kaur, J., Garg, U. and Bathla, G. Detection of cross-site scripting (XSS) attacks using machine learning techniques: A review. *Artif. Intell. Rev.* 3, 1-45 (2023).
13. Yadav, M. K. and Khan, M. Introduction to web terminology and web application attacks. *J. Web Dev. Web Des.* 8(1), 1-12 (2023).
14. Ghadekar, P., Ubale, D. and Gaikwad, V. Efficient web application vulnerabilities detection model. In *Application of Communication Computational Intelligence and Learning*, 299-308 (2023).
15. Fredj, O. B. et al. An OWASP top ten driven survey on web application protection methods. In *Risks and Security of Internet and Systems: 15th International Conference* (2021).
16. Safi, A. and Singh, S. A systematic literature review on phishing website detection techniques. *J. King Saud Univ.-Comput. Inf. Sci.* (2023).
17. Ma, J. and Hu, J. Safe consensus control of cooperative-competitive multi-agent systems via differential privacy. *Kybernetika* 58(3), 426-439 (2022).
18. Cao, K. et al. Improving physical layer security of uplink NOMA via energy harvesting jammers. *IEEE Trans. Inf. Forensics Secur.* 16, 786-799 (2020).
19. Murthy, K. R. *Prevention of SQL Injection Using a Comprehensive Input Sanitization Methodology* (2023).
20. Bohara, R. et al. A survey paper on cross-site scripting (XSS). Vol. 2 (2023).
21. Herman, H., Riadi, I. and Kurniawan, Y. Vulnerability detection with K-nearest neighbor and naive Bayes method using machine learning. *Int. J. Artif. Intell. Res.* 7, 1 (2023).
22. Priyaa, D., Devi, B. and Fragmented, M. I. Query Parse Tree Based SQL Injection Detection System for Web Applications (2016).
23. Nofal, D. E. and Amer, A. A. SQL injection attacks detection and prevention based on neuro-fuzzy technique. *Proc. Int. Conf. Adv. Intell. Syst. Inform.* 2020, 722-738 (2019).
24. Li, Q., Wang, F., Wang, J. and Li, W. LSTM-based SQL injection detection method for intelligent transportation systems. *IEEE Trans. Veh. Technol.* 68(5), 4182-4191 (2019).
25. Devi, A. et al. Prevention and detection of SQL injection attacks using generic decryption. *Adv. Distrib. Comput. Mach. Learn.* 155-163 (2020).
26. Durai, K. N., Subha, R. and Haldorai, A. A novel method to detect and prevent SQLIA using ontology to cloud web security. *Wirel. Pers. Commun.* 117(4), 2995-3014 (2021).
27. Devi, A. et al. Prevention and detection of SQL injection using query tokenization. In *Advances in Distributed Computing and Machine Learning*, 165-172 (2021).
28. Abaimov, S. and Bianchi, G. CODDLE: Code-injection detection with deep learning. *IEEE Access* 7, 12862-28617 (2019).
29. Krishnan, M., Lim, Y., Perumal, S. and Palanisamy, G. Detection and defending the XSS attack using novel hybrid stacking ensemble learning-based DNN approach. *Digital Communications and Networks* (2022).
30. Liu, Z., Fang, Y., Huang, C. and Han, J. GraphXSS: An efficient XSS payload detection approach based on graph convolutional network. *Comput. Secur.* 114, 102597 (2022).
31. Karacan, H. and Sevri, M. A. Novel data augmentation technique and deep learning model for web application security. *IEEE Access* 9 (2022).
32. Luo, A., Huang, W. and Fan, A. W. CNN-based approach to the detection of SQL injection attacks. In *2019 IEEE/ACIS 18th International Conference on Computer and Information Science (ICIS)*, 320-324 (2019).
33. Alaoui, R. L. Web attacks detection using stacked generalization ensemble for LSTMs and word embedding. *Proc. Comput. Sci.* 215, 687-696 (2022).
34. Zhang, W. et al. Deep neural network-based SQL injection detection method. *Secur. Commun. Netw.* 2022, 113 (2022).
35. Lodha, S. and Gundawar, A. SQL injection and its detection using machine learning algorithms and BERT. In *Social Informatics and Telecommunications Engineering*, Vol. 472 (2023).
36. Dawadi, B. R., Adhikari, B. and Srivastava, D. K. Deep learning technique-enabled web application firewall for the detection of web attacks. *Sensors* 23(4), 2073 (2023).
37. SQL-Injection-Extend [Online]. https://www.kaggle.com/datasets/alextrinity/sqlinjectionextend (2022).
38. Gimenez, C. T., Villegas, A. P. and Maranon, G. Data Set CSIC 2010. https://www.isi.csic.es/dataset/HTTP (2010).
39. Gimenez, C. T., Villegas, A. P. and Maranon, G. HTTP Data Set CSIC 2010. Information Security Institute of CSIC (2010).
40. Vartouni, M. et al. Auto-Encoder LSTM methods anomaly-based web applications firewall. Vol. 11(3), 49-56 (2019).
41. Luo, A., Huang, W. and Fan, W. A CNN-based approach to the detection of SQL injection attacks. *ICIS 2019*, 320-324 (2019).
42. Tang, P., Qiu, W., Huang, Z., Lian, H. and Liu, G. Detection of SQL injection based on artificial neural network. In *Knowledge-Based Systems*, Vol. 190 (2020).
43. Hubskyi, O., Babenko, T., Myrutenko, L. and Oksiiuk, O. Detection of SQL injection attack using neural networks. In *Mathematical Modeling and Simulation of Systems (MODS'2020)*, Vol. 1265 (2021).
44. Tekerek, A. A novel architecture for web-based attack detection using convolutional neural network. *Comput. Secur.* 100, 102096 (2021).

## Acknowledgements

The authors acknowledge Princess Nourah bint Abdulrahman University Researchers Supporting Project number `PNURSP2024R197`, Princess Nourah bint Abdulrahman University, Riyadh, Saudi Arabia, for supporting this work. The authors also thank Prince Sultan University for their support.

## Author contributions

J.T. and V.S. wrote the main manuscript, analyzed the results, and simulated the required models. V.V. and S.A. developed the idea for this work and supervised the overall project. V.S. and W.E.L. wrote the initial draft of the manuscript, prepared the required figures and supervised the project.

## Funding

This work is supported by Princess Nourah bint Abdulrahman University Researchers Supporting Project number `PNURSP2024R197`, Princess Nourah bint Abdulrahman University, Riyadh, Saudi Arabia.

## Competing interests

The authors declare no competing interests.

## Additional information

Correspondence and requests for materials should be addressed to V.V.  
Reprints and permissions information is available at `www.nature.com/reprints`.

**Publisher's note:** Springer Nature remains neutral with regard to jurisdictional claims in published maps and institutional affiliations.

## Open access

This article is licensed under a Creative Commons Attribution 4.0 International License, which permits use, sharing, adaptation, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons licence, and indicate if changes were made.
