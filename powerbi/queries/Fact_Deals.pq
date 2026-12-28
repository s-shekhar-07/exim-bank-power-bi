let
    Source = #"Data Gov+-+FY25+Q4",
    #"Added Custom" = Table.AddColumn(Source, "Decision Date Clean", each let
    raw = Text.Trim(Text.From([Decision Date]))
in
    if raw = null or raw = ""
    then null
    else if Text.Contains(raw, "-") and Text.Length(raw) = 8
    then
        Text.Start(raw, 6) & "20" & Text.End(raw, 2)
    else
        raw),
    #"Changed Type with Locale" = Table.TransformColumnTypes(#"Added Custom", {{"Decision Date Clean", type date}}, "en-US"),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type with Locale",{"Decision Date"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns",{{"Decision Date Clean", "Decision Date"}}),
    #"Added Custom1" = Table.AddColumn(#"Renamed Columns", "Effective Date Cleanlet", each let
    raw = Text.Trim(Text.From([Effective Date]))
in
    if raw = null or raw = ""
    then null
    else if Text.Contains(raw, "-")
    then
        let
            parts = Text.Split(raw, "-")
        in
            parts{0} & "/" & parts{1} & "/" & parts{2}
    else
        raw),
    #"Replaced Value" = Table.ReplaceValue(#"Added Custom1","N/A","0",Replacer.ReplaceText,{"Effective Date Cleanlet"}),
    #"Removed Columns1" = Table.RemoveColumns(#"Replaced Value",{"Effective Date Cleanlet"}),
    #"Added Custom2" = Table.AddColumn(#"Removed Columns1", "Effective Date Clean", each let
    raw = Text.Trim(Text.From([Effective Date]))
in
    if raw = null or raw = "" or raw = "N/A" or raw = "n/a" or raw = "NA"
    then null
    else if Text.Contains(raw, "-")
    then
        let
            parts = Text.Split(raw, "-")
        in
            parts{0} & "/" & parts{1} & "/" & parts{2}
    else
        raw),
    #"Changed Type with Locale1" = Table.TransformColumnTypes(#"Added Custom2", {{"Effective Date Clean", type date}}, "en-US"),
    #"Added Custom3" = Table.AddColumn(#"Changed Type with Locale1", "Expiration Date Clean", each let
    raw = Text.Trim(Text.From([Expiration Date]))
in
    if raw = null or raw = "" or raw = "N/A" or raw = "n/a" or raw = "NA"
    then null
    else if Text.Contains(raw, "-")
    then
        let
            parts = Text.Split(raw, "-")
        in
            parts{0} & "/" & parts{1} & "/" & parts{2}
    else
        raw),
    #"Removed Columns2" = Table.RemoveColumns(#"Added Custom3",{"Effective Date", "Expiration Date"}),
    #"Changed Type with Locale2" = Table.TransformColumnTypes(#"Removed Columns2", {{"Expiration Date Clean", type date}}, "en-US"),
    #"Renamed Columns1" = Table.RenameColumns(#"Changed Type with Locale2",{{"Effective Date Clean", "Effective Date"}, {"Expiration Date Clean", "Expiration Date"}}),
    #"Changed Type" = Table.TransformColumnTypes(#"Renamed Columns1",{{"Expiration Date", Currency.Type}, {"Approved/Declined Amount", Currency.Type}, {"Disbursed/Shipped Amount", Currency.Type}, {"Undisbursed Exposure Amount", Currency.Type}, {"Outstanding Exposure Amount", Currency.Type}, {"Small Business Authorized Amount", Currency.Type}, {"Woman Owned Authorized Amount", Currency.Type}, {"Minority Owned Authorized Amount", Currency.Type}, {"Fiscal Year", Int64.Type}}),
    #"Merged Queries" = Table.NestedJoin(#"Changed Type", {"Country", "Exporter City", "State Code", "State Name"}, Dim_Geography, {"Country", "Exporter City", "State Code", "State Name"}, "Dim_Geography", JoinKind.LeftOuter),
    #"Expanded Dim_Geography" = Table.ExpandTableColumn(#"Merged Queries", "Dim_Geography", {"GeoKey"}, {"GeoKey"}),
    #"Merged Queries1" = Table.NestedJoin(#"Expanded Dim_Geography", {"Program", "Policy Type", "Decision Authority", "Term"}, Dim_Program, {"Program", "Policy Type", "Decision Authority", "Term"}, "Dim_Program", JoinKind.LeftOuter),
    #"Expanded Dim_Program" = Table.ExpandTableColumn(#"Merged Queries1", "Dim_Program", {"ProgramKey"}, {"ProgramKey"}),
    #"Merged Queries2" = Table.NestedJoin(#"Expanded Dim_Program", {"Brokered", "Deal Cancelled", "Diversity Category"}, Dim_BusinessType, {"Brokered", "Deal Cancelled", "Diversity Category"}, "Dim_BusinessType", JoinKind.LeftOuter),
    #"Expanded Dim_BusinessType" = Table.ExpandTableColumn(#"Merged Queries2", "Dim_BusinessType", {"BusinessKey"}, {"BusinessKey"}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Expanded Dim_BusinessType",{{"Expiration Date", type date}}),
    #"Removed Columns3" = Table.RemoveColumns(#"Changed Type1",{"Brokered", "Deal Cancelled", "Country", "Program", "Policy Type", "Decision Authority", "NAICS code", "Term", "Exporter City", "State Code", "State Name", "Diversity Category"}),
    #"Changed Type with Locale3" = Table.TransformColumnTypes(#"Removed Columns3", {{"Expiration Date", type date}}, "en-US")
in
    #"Changed Type with Locale3"
