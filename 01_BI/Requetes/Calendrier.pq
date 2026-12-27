// Aissatou Diallo / Ateliers Nova
let
    Dates = Table.FromColumns({List.Dates(#date(2026,1,1),365,#duration(1,0,0,0))}, type table [Date=date]),
    Annee = Table.AddColumn(Dates, "Année", each Date.Year([Date]), Int64.Type),
    Trim = Table.AddColumn(Annee, "Trimestre", each "T" & Text.From(Date.QuarterOfYear([Date])), type text),
    Ordre = Table.AddColumn(Trim, "OrdreMois", each Date.Month([Date]), Int64.Type),
    Libelles = Table.AddColumn(Ordre, "Mois", each Date.ToText([Date], "MMMM", "fr-FR"), type text)
in
    Libelles
