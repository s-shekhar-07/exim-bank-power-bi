let
    Source = #"Data Gov+-+FY25+Q4",
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Fiscal Year", "Brokered", "Deal Cancelled", "Diversity Category"}),
    #"Removed Columns" = Table.RemoveColumns(#"Removed Other Columns",{"Fiscal Year"}),
    #"Removed Duplicates" = Table.Distinct(#"Removed Columns"),
    #"Added Index" = Table.AddIndexColumn(#"Removed Duplicates", "Index", 1, 1, Int64.Type),
    #"Renamed Columns" = Table.RenameColumns(#"Added Index",{{"Index", "BusinessKey"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns",{"BusinessKey", "Brokered", "Deal Cancelled", "Diversity Category"})
in
    #"Reordered Columns"
