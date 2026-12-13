# Parking and Car Rental System

A MATLAB command-line app for parking-space management and car rental. It uses console menus, Excel-backed records, parking availability checks, rental pricing, and MATLAB charting.

## Features

- Main menu for administrator and user workflows.
- User sign-in and registration, backed by Excel worksheets.
- Parking-space lookup and availability checks across a 3 × 3 parking layout.
- Hourly parking-price calculation.
- Car-model selection with hourly rental pricing.
- Optional driver selection and driver-rate display.
- Administrator menu for viewing and removing user records.
- Excel workbooks used for account, parking, vehicle, and rate data.

## Project structure

```text
Parking-and-car-rental/
├── README.md
└── matlab_project/
    ├── Main.m
    ├── Parking.m
    ├── UserOptions.m
    ├── AdminOptions.m
    ├── SignUp.m
    ├── login.m
    ├── GetData.m
    ├── Data.xlsx
    ├── information.xlsx
    └── main_app.m
```

## Requirements

- MATLAB with support for the spreadsheet functions used by the project (`xlsread`, `xlswrite`, and `writematrix`).
- The two workbook files, `Data.xlsx` and `information.xlsx`, available in MATLAB's current working directory when the application runs.

Spreadsheet function behavior can vary by MATLAB release and operating system. Some operations may require Microsoft Excel or a compatible spreadsheet configuration.

## Run the application

1. Clone the repository and open MATLAB.
2. Change the current folder to the project source directory:

   ```matlab
   cd('matlab_project')
   ```

3. Start the main menu:

   ```matlab
   Main
   ```

Use the interactive prompts to select the administrator or user path, then choose the parking or car-rental workflow.

## Data files

- `Data.xlsx` stores user and administrator login records, along with parking-space data.
- `information.xlsx` contains car-model and driver/rate information used by the rental flow.

The app reads and writes these workbooks while it runs. Use non-sensitive test data for demos; do not store real account passwords in the spreadsheets.

## Implementation notes

- The menus use console input and output.
- Parking, account, vehicle, and rate data are stored in Excel workbooks.
