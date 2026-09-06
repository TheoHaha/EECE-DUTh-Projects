% Θεόδωρος Μιχαηλίδης 57798
function data = getData()
    % Set up the Import Options and import the data
    opts = spreadsheetImportOptions("NumVariables", 9);

    % Specify sheet, variable types and range
    opts.Sheet = "Sheet1";
    opts.VariableTypes = ["double" "double" "double" "double" "double" "double" "double" "double" "double"];
    opts.DataRange = "B4:J13";

    % Import all data
    data = readtable("askisi3_2_data.xlsx", opts, "UseExcel", false);
    data = table2array(data);
end