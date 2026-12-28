let
    Source = #"Data Gov+-+FY25+Q4",
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Fiscal Year", "Country", "Exporter City", "State Code", "State Name"}),
    #"Removed Columns" = Table.RemoveColumns(#"Removed Other Columns",{"Fiscal Year"}),
    #"Removed Duplicates" = Table.Distinct(#"Removed Columns"),
    #"Added Index" = Table.AddIndexColumn(#"Removed Duplicates", "Index", 1, 1, Int64.Type),
    #"Renamed Columns" = Table.RenameColumns(#"Added Index",{{"Index", "GeoKey"}}),
    #"Sorted Rows" = Table.Sort(#"Renamed Columns",{{"GeoKey", Order.Ascending}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Sorted Rows",{"GeoKey", "Country", "Exporter City", "State Code", "State Name"})
in
    #"Reordered Columns"
