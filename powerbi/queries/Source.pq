let
    Source = Csv.Document(File.Contents("C:\path\to\Data.Gov+-+FY25+Q4.csv"),[Delimiter=",", Columns=34, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    #"Removed Columns" = Table.RemoveColumns(#"Promoted Headers",{"", "Loan Interest Rate", "Working Capital Delegated Authority", "Deal Number", "Primary Applicant", "Primary Lender", "Primary Exporter", "Primary Borrower", "Primary Source of Repayment (PSOR)", "Product Description"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns",{{"Brokered ", "Brokered"}}),
    #"Replaced Value" = Table.ReplaceValue(#"Renamed Columns","N/A","INTL",Replacer.ReplaceText,{"Primary Exporter State Code"}),
    #"Replaced Value1" = Table.ReplaceValue(#"Replaced Value","N/A","International / Unknown",Replacer.ReplaceText,{"Primary Exporter State Name"}),
    #"Replaced Value2" = Table.ReplaceValue(#"Replaced Value1","N/A","Unknown City",Replacer.ReplaceText,{"Primary Exporter City"}),
    #"Replaced Value3" = Table.ReplaceValue(#"Replaced Value2",null,"N/A",Replacer.ReplaceValue,{"Policy Type"}),
    #"Replaced Value4" = Table.ReplaceValue(#"Replaced Value3","N/A","Unknown",Replacer.ReplaceText,{"Decision Authority"}),
    #"Replaced Value5" = Table.ReplaceValue(#"Replaced Value4",null,"Unknown",Replacer.ReplaceValue,{"Decision Authority"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Replaced Value5",{{"Primary Exporter City", "Exporter City"}, {"Primary Exporter State Code", "State Code"}, {"Primary Exporter State Name", "State Name"}, {"Primary Export Product NAICS/SIC code", "NAICS code"}}),
    #"Changed Type" = Table.TransformColumnTypes(#"Renamed Columns1",{{"Woman Owned Authorized Amount", Currency.Type}, {"Minority Owned Authorized Amount", Currency.Type}, {"Small Business Authorized Amount", Currency.Type}, {"Disbursed/Shipped Amount", Currency.Type}, {"Approved/Declined Amount", Currency.Type}}),
    #"Added Conditional Column" = Table.AddColumn(#"Changed Type", "Diversity Category", each if [Woman Owned Authorized Amount] > 0 then "Woman Owned" else if [Minority Owned Authorized Amount] > 0 then "Minority Owned" else if [Small Business Authorized Amount] > 0 then "Small Business" else "Standard")
in
    #"Added Conditional Column"
