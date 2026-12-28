let
    Source = #"Data Gov+-+FY25+Q4",
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Fiscal Year", "Program", "Policy Type", "Decision Authority", "Term"}),
    #"Removed Columns" = Table.RemoveColumns(#"Removed Other Columns",{"Fiscal Year"}),
    #"Removed Duplicates" = Table.Distinct(#"Removed Columns"),
    #"Added Index" = Table.AddIndexColumn(#"Removed Duplicates", "Index", 1, 1, Int64.Type),
    #"Renamed Columns" = Table.RenameColumns(#"Added Index",{{"Index", "ProgramKey"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns",{"ProgramKey", "Program", "Policy Type", "Decision Authority", "Term"}),
    #"Sorted Rows" = Table.Sort(#"Reordered Columns",{{"ProgramKey", Order.Ascending}})
in
    #"Sorted Rows"
