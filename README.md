# Measuring the Restrictiveness of Global Firearms Licensing Legislation Through Large Language Models and Pairwise Comparisons
## Abstract
Control over civilian firearm ownership is a central component of national firearm policy, with countries generally adopting similar regulatory frameworks while differing in specific requirements governing firearms. Despite these similarities, evaluating firearm legislation across states presents challenges, especially when extended beyond smaller groups of nations. To address this challenge, this study uses large language model-based pairwise comparisons of firearm licensing legislation and applies a Bradley-Terry model to estimate their relative restrictiveness. Using an existing policy index developed by Hurka & Knill, the methodology is initially evaluated by comparing rankings across 16 Western European countries. Following this evaluation, the methodology is applied to firearm licensing legislation across nearly all countries worldwide, producing a ranking of national licensing legislative restrictiveness. These rankings are then used to examine the relationship between firearm policy restrictiveness and differences in firearm-related mortality and illicit firearm prevalence across countries. By examining these relationships, this study contributes to the understanding of how government control over civilian firearm ownership relates to the state’s ability to regulate the use of violence and maintain its authority.

## Author
Alex Dillon, American University

## Acknowledgements
This project was completed with guidance and support from Dr. Wu, whose support helped shape its development.

## Programming Languages, Platforms, and Libraries Used
### Programming Languages
 - Python
 - R
### Platforms
 - Google Colab
 - RStudio
### Python Libraries
 - pandas
 - random
 - os
 - openai
### R Libraries
 - haven
 - ggplot2
 - stringr
 - dplyr
 - readxl
 - BradleyTerry2

## Installation, Compilation, and Running Instructions
### Python
1. Open Python Code/Pairwise_Comparisons.ipynb in Google Colab
2. Install the following python libraries:
``` bash
!pip install pandas openai
```
3. Upload the Global Firearm Legislation Compared.xlsx to your Google Drive and make sure the file path in the notebook matches the datasets location
4. Add your OpenAI API key to Google Colab Secrets with the name OPENAI_API_KEY
5. Run the notebook in order to create pairwise comparisons
6. The results will be exported as a csv file

### R
1. Open R Code/Pairwise Analysis.R in RStudio
2. Install the following R package:
``` bash
install.packages(c("haven", "ggplot2", "stringr", "dplyr", "readxl", "BradleyTerry2"))
```
3. Retrieve input files from the Data Files folder
4. Check that the file paths in the script are correct
5. Run the code to create country rankings, validation stats, regression models, and visualizations

## Data Sources
Listed below are the datasets used to examine firearm legislation and its relationship to illicit and unregistered firearm prevalence and firearm-related deaths:
 - Firearm Legislation: Global firearm legislation data for 198 countries. Provides the legislation used in the pairwise comparisons.
 - Population Counts: United Nations population data from 2017, used to calculate rates.
 - Illicit and Unregistered Firearms: Small Arms Survey data used to examine the estimated number of unregistered and illicit firearms in 2017.
 - Firearm-Related Deaths: Institute for Health Metrics and Evaluation (IHME) data used to examine firearm-related mortality in 2017.

## Methodology
### Legislative Coverage
Firearm licensing legislation was examined across five different areas:
1. Civilian Firearm Possession
2. Minimum Age for Possession
3. License/Permit Requirements
4. Genuine Reason Requirements
5. Mandatory Background Checks

### Pairwise Comparisons
An OpenAI large language model was used to compare national firearm licensing legislation across 189 countries. Each country was compared against 10 randomly selected countries, resulting in 1,890 comparisons. Each comparisons was conducted three times, with majority voting being used to determine the result of the comparisons.

### Bradley-Terry Model
The results from the pairwise comparisons were used to estimate the relative restrictiveness of firearm licensing legislation using a Bradley-Terry model. The model produced ability scores for each country based on its pairwise comparison outcomes, while also taking into account the relative strength of the countries it was compared against. These scores were then used to rank the restrictiveness of firearm licensing legislation across countries.

### Validation
The resulting rankings of 16 Western European countries were compared against those produced by Hurka and Knill in 2010 to evaluate the relationship between the two rankings. Kendall's rank correlation and Spearman's rank correlation were used to measure the agreement between the two rankings.

### Linear Regression
Linear regression was used to examine the relationship between firearm legislation restrictiveness and firearm-related outcomes across countries. The study examined the relationship between the Bradley-Terry ability scores, estimates of unregistered and illicit firearms, and firearm-related deaths. Rates per 100,000 people were calculated for the firearm-related outcomes to account for differences in population size across countries.

## Results
### Country Rankings
The Bradley-Terry model produced ability scores for 189 countries. The countries with the highest and lowest rankings and scores are shown below.

| Most Restrictive | Ability Score | Ranking | Least Restrictive | Ability Score | Ranking |
| --- | --- | --- | --- | --- | --- |
| Palau | 13.53812 | 1 | Guinea | -2.34091 | 189 |
| Micronesia (FSM) | 13.25822 | 2 | São Tomé and Príncipe | -2.31417 | 188 |
| Timor-Leste | 13.13548 | 3 | Comoros | -2.06077 | 187 |
| North Korea | 12.62793 | 4 | United States of America | -1.37265 | 186 |
| Liberia | 12.42860 | 5 | Tonga | -1.16650 | 185 |

### Validation Results
The rankings of 16 Western European countries were compared to those produced by Hurka and Knill using the exact same countries. The comparisons produced a Spearman's rank correlation coefficient of 0.36 and a Kendall's rank correlation coefficient of 0.27. However, neither relationship was statistically significant, indicating weak agreement between the two rankings.

### Linear Regression Results
![Legislative Restrictiveness vs. Illicit and Unregistered Firearms](Images/Legislative_Restrictiveness_vs._Illicit_and_Unregistered_Firearms.jpg)

![Legislative Restrictiveness vs. Firearm Deaths](Images/Legislative_Restrictiveness_vs._Firearm_Deaths.jpg)

The linear regression model identified a statistically significant negative relationship between firearm licensing restrictiveness and estimates of unregistered and illicit firearms, producing a p-value of 0.015 and a coefficient of -903. This suggests that more restrictive firearm licensing legislation was associated with a reduction in the number of illicit and unregistered firearms held by civilians. No statistically significant relationship was identified between firearm licensing restrictiveness and firearm-related deaths. These results do not establish causation between the variables.

## Limitations
The following limitations should be kept in mind when interpreting the results of this study:
1. Legislative Data Availability: This study uses available legislative text to complete pairwise comparisons. Incomplete and inaccurate legislative text across countries can effect the reliability of the rankings produced.
2. Large Language Model Comparisons: Pairwise comparisons are conducted using large language models, which may be sensitive to specific wording or structures in legislative text. Therefore, inconsistencies in the comparisons may exist.
3. Validation: Comparisons against Hurka and Knill's 2010 rankings are limited to 16 Western European countries. The date and scope of the original rankings limit the applicability of the validation results.
4. Interpretation of the Rankings: The resulting rankings measure the restrictiveness of the text provided. They do not measure the extent of enforcement or implementation of such text.

## Large Language Model Usage
OpenAI's GPT-6 Luna model was used to conduct the pairwise comparisons on December 3, 2026. The model compared individual pairs of countries using legislative text that covered five key areas of firearm licensing. Each comparison was conducted three separate times to improve the reliability of the results.

## References
1. Alpers, Philip, Joel Negin, and Miles Lovell. “Global Firearms Legislation Compared.” figshare, 5 Aug. 2026, https://doi.org/10.6084/m9.figshare.32656452.
2. Global Burden of Disease Collaborative Network. Global Burden of Disease Study 2017 (GBD 2017) Results. Institute for Health Metrics and Evaluation (IHME), 2018, https://vizhub.healthdata.org/gbd-results/.
3. Hurka, Steffen, and Christoph Knill. “Does Regulation Matter? A Cross-National Analysis of the Impact of Gun Policies on Homicide and Suicide Rates.” Regulation & Governance, vol. 14, no. 4, 2020, pp. 617-860. https://doi.org/10.1111/rego.12235.
4. Karp, Aaron. Estimating Global Civilian-Held Firearm Numbers. Small Arms Survey, June 2018, https://www.smallarmssurvey.org/sites/default/files/resources/SAS-BP-Civilian-Firearms-Numbers.pdf.
5. United Nations. Department of Economic and Social Affairs, Population Division. Population Division Data Portal, United Nations, https://population.un.org/dataportal/home.
