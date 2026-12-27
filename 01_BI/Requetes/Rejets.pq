// Aissatou Diallo / Ateliers Nova
let
    Cle = Table.SelectColumns(Production,{"Site","DateMois","Dimension","Surface","Assemblage"}),
    Long = Table.Unpivot(Cle,{"Dimension","Surface","Assemblage"},"Cause","Nombre"),
    Types = Table.TransformColumnTypes(Long,{{"Nombre",Int64.Type},{"Cause",type text}})
in
    Types
