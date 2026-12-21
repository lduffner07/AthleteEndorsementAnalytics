
# Beyond the Game | Athlete Endorsement Analytics

An end-to-end data analytics project exploring athlete endorsement earnings, sponsorship trends, and revenue composition across the NBA, tennis, and soccer from 2014–2021.

## Interactive Dashboard

[View the Tableau Public Dashboard](https://public.tableau.com/app/profile/lindsey.duffner/viz/BeyondtheGameAthleteEndorsementAnalytics/Dashboard1)

![Athlete Endorsement Analytics Dashboard](images/dashboard.png)

## Project Objective

This project investigates how endorsement earnings vary across sports, how athlete income composition differs, and how individual superstar athletes influence broader market trends.

### Key Business Questions

- Which sport generates the highest average endorsement earnings among sampled athletes?
- Which athletes rely most heavily on endorsements as a source of income?
- How have endorsement earnings changed over time?
- How does Roger Federer influence tennis endorsement averages?
- Which athletes generate the highest cumulative recorded endorsement earnings?

## Tools & Technologies

- **Python:** Data preparation and exploratory analysis
- **Pandas:** Data cleaning, transformation, and feature engineering
- **SQLite:** Database creation and management
- **SQL:** Aggregations, CTEs, window functions, and sensitivity analysis
- **Tableau:** Interactive visualization and business intelligence
- **Jupyter Notebook:** Reproducible analytical workflow

## Data Preparation

The original dataset contained 330 athlete-year observations.

Data preparation included:

- Identifying missing values and checking for duplicates
- Standardizing column names
- Filtering to 2014–2021 for consistent endorsement data
- Calculating endorsement earnings as a percentage of total earnings
- Validating calculated values
- Exporting cleaned data to CSV and SQLite

The final dataset contains 240 athlete-year observations across three sports.

## Key Findings

### 1. Tennis Has the Highest Endorsement Reliance

Endorsements account for an average share of total earnings of approximately:

| Sport | Average Endorsement Share |
|---|---:|
| Tennis | 71.0% |
| NBA | 39.2% |
| Soccer | 25.1% |

This highlights differences in revenue composition among the highest-paid athletes across sports.

### 2. The Federer Effect

Removing Roger Federer from the analysis reduces average tennis endorsement earnings by approximately 23.4%, shifting the NBA into first place.

This demonstrates the importance of sensitivity analysis when individual observations heavily influence aggregate results.

### 3. NBA Endorsement Growth

Average endorsement earnings increased between 2014 and 2021 across all three sports.

| Sport | Growth |
|---|---:|
| NBA | 101.0% |
| Soccer | 81.7% |
| Tennis | 44.1% |

The NBA experienced the strongest percentage growth within the observed sample.

## Business Implications

- Endorsement reliance varies considerably across sports.
- Superstar athletes can disproportionately influence market averages.
- Historical endorsement growth can help identify potential areas for further sponsorship research.
- Sensitivity analysis provides important context when evaluating athlete marketability.

## Project Structure

    AthleteEndorsementAnalytics/
    ├── data/
    ├── images/
    │   └── dashboard.png
    ├── data_exploration.ipynb
    ├── analysis.sql
    ├── requirements.txt
    ├── .gitignore
    └── README.md

## How to Run

1. Download the original dataset from Kaggle.
2. Create a `data` folder and place `Athletes Earnings.xlsx` inside it.
3. Install the required dependencies:

       pip install -r requirements.txt

4. Open `data_exploration.ipynb` and run all cells.
5. The notebook generates the cleaned CSV and SQLite database.
6. Execute `analysis.sql` against the generated database to explore the SQL analysis independently.

## Data Source & Limitations

[Original Kaggle Dataset](https://www.kaggle.com/datasets/dimitrisangelide/top-10-highestpaid-athletes-tennis-nba-soccer)

- The dataset is based on Forbes athlete earnings data.
- The sample represents the ten highest-paid athletes per sport per year, not the entire professional athlete population.
- Athletes may appear in multiple years.
- Monetary values are interpreted as USD millions based on corresponding reported earnings figures.
- Historical growth is not adjusted for inflation.
- Endorsement earnings do not directly measure sponsorship return on investment.
- Raw and generated datasets are excluded from this repository pending verification of redistribution permissions.

## Author

Lindsey Duffner

Computer Science | University of Florida

