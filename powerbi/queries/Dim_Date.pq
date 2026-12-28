let
    StartDate   = #date(2006, 10, 1),
    EndDate     = #date(2030, 12, 31),
    DayCount    = Duration.Days(EndDate - StartDate) + 1,
    DateList    = List.Dates(StartDate, DayCount, #duration(1,0,0,0)),
    DateTable   = Table.FromList(
                      DateList,
                      Splitter.SplitByNothing(),
                      {"Date"}
                  ),
    TypedDate   = Table.TransformColumnTypes(
                      DateTable,{{"Date", type date}}
                  ),
    AddCalYear  = Table.AddColumn(TypedDate, "Calendar Year",
                      each Date.Year([Date]), Int64.Type),
    AddFY       = Table.AddColumn(AddCalYear, "Fiscal Year",
                      each if Date.Month([Date]) >= 10
                           then Date.Year([Date]) + 1
                           else Date.Year([Date]),
                      Int64.Type),
    AddMonthNum = Table.AddColumn(AddFY, "Month Number",
                      each Date.Month([Date]), Int64.Type),
    AddMonthNm  = Table.AddColumn(AddMonthNum, "Month Name",
                      each Date.ToText([Date], "MMMM"), type text),
    AddCalQtr   = Table.AddColumn(AddMonthNm, "Calendar Quarter",
                      each "Q" & Text.From(Date.QuarterOfYear([Date])),
                      type text),
    AddFYQtr    = Table.AddColumn(AddCalQtr, "FY Quarter",
                      each
                          let
                              m   = Date.Month([Date]),
                              fy  = if m >= 10
                                    then Date.Year([Date]) + 1
                                    else Date.Year([Date]),
                              fym = if m >= 10 then m - 9 else m + 3,
                              q   = Number.RoundUp(fym / 3)
                          in
                              "FY" & Text.From(fy) & " Q" & Text.From(q),
                      type text),
    AddYrMth    = Table.AddColumn(AddFYQtr, "Year-Month",
                      each Text.From([Calendar Year]) & "-"
                           & Text.PadStart(
                                 Text.From([Month Number]), 2, "0"
                             ),
                      type text),
    AddDayName  = Table.AddColumn(AddYrMth, "Day Name",
                      each Date.ToText([Date], "dddd"), type text),
    AddWeekend  = Table.AddColumn(AddDayName, "Is Weekend",
                      each Date.DayOfWeek([Date], Day.Monday) >= 5,
                      type logical)
in
    AddWeekend
