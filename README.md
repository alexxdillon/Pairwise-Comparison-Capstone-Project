# Measuring the Restrictiveness of Global Firearms Licensing Legislation Through Large Language Models and Pairwise Comparisons
## Abstract
Control over civilian firearm ownership is a central component of national firearm policy, with countries generally adopting similar regulatory frameworks while differing in specific requirements governing firearms. Despite these similarities, evaluating firearm legislation across states presents challenges, especially when extended beyond smaller groups of nations. To address this challenge, this study uses large language model-based pairwise comparisons of firearm licensing legislation and applies a Bradley-Terry model to estimate their relative restrictiveness. Using an existing policy index develop by Hurka & Knill, the methodology is initially evaluated by comparing rankings across 16 Western European countries. Following this evaluation, the methodology is applied to firearm licensing legislation across nearly all countries worldwide, producing a ranking of national licensing legislative restrictiveness. These rankings are then used to examine the relationship between firearm policy restrictiveness and differences in firearm-related mortality and illicit firearm prevalence across countries. By examining these relationships, this study contributes to the understanding of how government control over civilian firearm ownership relates to the state’s ability to regulate the use of violence and maintain its authority.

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

