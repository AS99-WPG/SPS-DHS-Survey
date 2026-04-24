* Encoding: UTF-8.

DATASET ACTIVATE DataSet1.
WEIGHT BY HV005.

RECODE HV201 (10=1) (99=SYSMIS) (11=1) (12=1) (13=1) (20=0) (21=0) (30=0) (31=0) (40=0) (41=0) 
    (42=0) (43=0) (51=0) (61=0) (62=0) (71=0) (ELSE=SYSMIS) INTO Improved_Water.
VARIABLE LABELS  Improved_Water 'Improved_Water'.
EXECUTE.

RECODE HV205 (10=1) (11=1) (12=1) (13=1) (14=1) (15=1) (20=1) (21=1) (22=1) (23=1) (30=0) (31=0) 
    (41=0) (42=0) (43=0) (96=0) (99=SYSMIS) (ELSE=SYSMIS) INTO Improved_Sanitation.
VARIABLE LABELS  Improved_Sanitation 'Improved_Sanitation'.
EXECUTE.

COMPUTE ImprovemenWt_ASH=Improved_Water + Improved_Sanitation.
EXECUTE.

FREQUENCIES VARIABLES=Improved_Water Improved_Sanitation
  /ORDER=ANALYSIS.

CROSSTABS
  /TABLES=HV201 BY Improved_Water
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT
  /COUNT ROUND CELL
  /BARCHART.

LOGISTIC REGRESSION VARIABLES Improved_Sanitation
  /METHOD=ENTER HV024 HV025 HV206 HV207 HV208 HV209 HV210 HV211 HV212 
  /CRITERIA=PIN(.05) POUT(.10) ITERATE(20) CUT(.5).

LOGISTIC REGRESSION VARIABLES Improved_Sanitation
  /METHOD=ENTER Improved_PipedWater 
  /CRITERIA=PIN(.05) POUT(.10) ITERATE(20) CUT(.5).

LOGISTIC REGRESSION VARIABLES Improved_Sanitation
  /METHOD=ENTER Improved_PipedWater HV009 HV014 HV010 HV011 HV025 HV024 HV204 HV206 HV207 HV208 
    HV209 HV210 HV211 HV212 HV213 
  /CRITERIA=PIN(.05) POUT(.10) ITERATE(20) CUT(.5).

* Chart Builder.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=HV025 Improved_Sanitation MISSING=LISTWISE 
    REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /COLORCYCLE COLOR1(85,150,230), COLOR2(215,0,51), COLOR3(41,134,38), COLOR4(243,103,42), 
    COLOR5(155,0,0), COLOR6(0,180,160), COLOR7(255,196,226), COLOR8(171,73,243), COLOR9(95,195,56), 
    COLOR10(63,90,168), COLOR11(254,130,180), COLOR12(208,202,140), COLOR13(204,134,63), 
    COLOR14(119,55,143), COLOR15(236,230,208), COLOR16(69,70,71), COLOR17(92,202,136), 
    COLOR18(208,83,52), COLOR19(204,127,228), COLOR20(225,188,29), COLOR21(237,75,75), 
    COLOR22(28,205,205), COLOR23(92,113,72), COLOR24(225,139,14), COLOR25(9,38,114), 
    COLOR26(90,100,94), COLOR27(155,0,0), COLOR28(207,172,227), COLOR29(150,145,145), 
    COLOR30(63,235,124)
  /FRAME OUTER=NO INNER=NO
  /GRIDLINES XAXIS=NO YAXIS=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: HV025=col(source(s), name("HV025"), unit.category())
  DATA: Improved_Sanitation=col(source(s), name("Improved_Sanitation"), unit.category())
  GUIDE: axis(dim(1), label("Type of place of residence"))
  GUIDE: axis(dim(2), label("Improved_Sanitation"))
  GUIDE: text.title(label("Simple Bar of Improved_Sanitation by Type of place of residence"))
  SCALE: cat(dim(1), include("1", "2"))
  SCALE: cat(dim(2), include("1.00"))
  ELEMENT: interval(position(HV025*Improved_Sanitation), shape.interior(shape.square))
END GPL.

GRAPH
  /LINE(SIMPLE)=COUNT BY Improved_Sanitation
  /PANEL COLVAR=HV025 COLOP=CROSS ROWVAR=Improved_PipedWater ROWOP=CROSS.

* Chart Builder.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=HV024 Improved_Sanitation MISSING=LISTWISE 
    REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /COLORCYCLE COLOR1(85,150,230), COLOR2(215,0,51), COLOR3(41,134,38), COLOR4(243,103,42), 
    COLOR5(155,0,0), COLOR6(0,180,160), COLOR7(255,196,226), COLOR8(171,73,243), COLOR9(95,195,56), 
    COLOR10(63,90,168), COLOR11(254,130,180), COLOR12(208,202,140), COLOR13(204,134,63), 
    COLOR14(119,55,143), COLOR15(236,230,208), COLOR16(69,70,71), COLOR17(92,202,136), 
    COLOR18(208,83,52), COLOR19(204,127,228), COLOR20(225,188,29), COLOR21(237,75,75), 
    COLOR22(28,205,205), COLOR23(92,113,72), COLOR24(225,139,14), COLOR25(9,38,114), 
    COLOR26(90,100,94), COLOR27(155,0,0), COLOR28(207,172,227), COLOR29(150,145,145), 
    COLOR30(63,235,124)
  /FRAME OUTER=NO INNER=NO
  /GRIDLINES XAXIS=NO YAXIS=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: HV024=col(source(s), name("HV024"), unit.category())
  DATA: Improved_Sanitation=col(source(s), name("Improved_Sanitation"), unit.category())
  GUIDE: axis(dim(1), label("Region"))
  GUIDE: axis(dim(2), label("Improved_Sanitation"))
  GUIDE: text.title(label("Simple Bar of Improved_Sanitation by Region"))
  SCALE: cat(dim(1), include("1", "2", "3", "4"))
  SCALE: cat(dim(2), include("1.00"))
  ELEMENT: interval(position(HV024*Improved_Sanitation), shape.interior(shape.square))
END GPL.

GRAPH
  /BAR(SIMPLE)=COUNT BY Improved_Sanitation
  /PANEL COLVAR=HV024 HV025 COLOP=CROSS ROWVAR=HV206 HV207 HV208 HV209 HV210 HV211 HV212 
    ROWOP=CROSS.

GRAPH
  /BAR(SIMPLE)=COUNT BY Improved_Sanitation
  /PANEL COLVAR=HV024 HV025 COLOP=CROSS.

GRAPH
  /BAR(SIMPLE)=COUNT BY Improved_Sanitation
  /PANEL COLVAR=Improved_PipedWater COLOP=CROSS.

COMPUTE AssetCount=HV206 + HV207 + HV208 + HV209 + HV210 + HV211 + HV212.
EXECUTE.

RECODE AssetCount (0 thru 2=1) (3 thru 5=2) (5 thru 7=3) INTO AssetGroup.
VARIABLE LABELS  AssetGroup 'AssetGroup'.
EXECUTE.

* Chart Builder.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=AssetGroup Improved_Sanitation MISSING=LISTWISE 
    REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /COLORCYCLE COLOR1(85,150,230), COLOR2(215,0,51), COLOR3(41,134,38), COLOR4(243,103,42), 
    COLOR5(155,0,0), COLOR6(0,180,160), COLOR7(255,196,226), COLOR8(171,73,243), COLOR9(95,195,56), 
    COLOR10(63,90,168), COLOR11(254,130,180), COLOR12(208,202,140), COLOR13(204,134,63), 
    COLOR14(119,55,143), COLOR15(236,230,208), COLOR16(69,70,71), COLOR17(92,202,136), 
    COLOR18(208,83,52), COLOR19(204,127,228), COLOR20(225,188,29), COLOR21(237,75,75), 
    COLOR22(28,205,205), COLOR23(92,113,72), COLOR24(225,139,14), COLOR25(9,38,114), 
    COLOR26(90,100,94), COLOR27(155,0,0), COLOR28(207,172,227), COLOR29(150,145,145), 
    COLOR30(63,235,124)
  /FRAME OUTER=NO INNER=NO
  /GRIDLINES XAXIS=NO YAXIS=NO.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: AssetGroup=col(source(s), name("AssetGroup"), unit.category())
  DATA: Improved_Sanitation=col(source(s), name("Improved_Sanitation"), unit.category())
  GUIDE: axis(dim(1), label("AssetGroup"))
  GUIDE: axis(dim(2), label("Improved_Sanitation"))
  GUIDE: text.title(label("Simple Bar of Improved_Sanitation by AssetGroup"))
  SCALE: cat(dim(1), include("1.00", "2.00", "3.00"))
  SCALE: cat(dim(2), include("1.00"))
  ELEMENT: interval(position(AssetGroup*Improved_Sanitation), shape.interior(shape.square))
END GPL.

GRAPH
  /BAR(SIMPLE)=COUNT BY Improved_Sanitation
  /PANEL COLVAR=AssetGroup COLOP=CROSS ROWVAR=Improved_PipedWater ROWOP=CROSS.

LOGISTIC REGRESSION VARIABLES Improved_Sanitation
  /METHOD=ENTER Improved_PipedWater HV009 HV014 HV010 HV011 HV025 HV024 HV204 HV206 HV207 HV208 
    HV209 HV210 HV211 HV212 HV213 
  /SAVE=PRED
  /CRITERIA=PIN(.05) POUT(.10) ITERATE(20) CUT(.5).

* Chart Builder.
GGRAPH
  /GRAPHDATASET NAME="graphdataset" VARIABLES=AssetGroup MEAN(PRE_1)[name="MEAN_PRE_1"] 
    Improved_PipedWater MISSING=LISTWISE REPORTMISSING=NO
  /GRAPHSPEC SOURCE=INLINE
  /COLORCYCLE COLOR1(85,150,230), COLOR2(215,0,51), COLOR3(41,134,38), COLOR4(243,103,42), 
    COLOR5(155,0,0), COLOR6(0,180,160), COLOR7(255,196,226), COLOR8(171,73,243), COLOR9(95,195,56), 
    COLOR10(63,90,168), COLOR11(254,130,180), COLOR12(208,202,140), COLOR13(204,134,63), 
    COLOR14(119,55,143), COLOR15(236,230,208), COLOR16(69,70,71), COLOR17(92,202,136), 
    COLOR18(208,83,52), COLOR19(204,127,228), COLOR20(225,188,29), COLOR21(237,75,75), 
    COLOR22(28,205,205), COLOR23(92,113,72), COLOR24(225,139,14), COLOR25(9,38,114), 
    COLOR26(90,100,94), COLOR27(155,0,0), COLOR28(207,172,227), COLOR29(150,145,145), 
    COLOR30(63,235,124)
  /FRAME OUTER=NO INNER=NO
  /GRIDLINES XAXIS=NO YAXIS=YES.
BEGIN GPL
  SOURCE: s=userSource(id("graphdataset"))
  DATA: AssetGroup=col(source(s), name("AssetGroup"), unit.category())
  DATA: MEAN_PRE_1=col(source(s), name("MEAN_PRE_1"))
  DATA: Improved_PipedWater=col(source(s), name("Improved_PipedWater"), unit.category())
  GUIDE: axis(dim(1), label("AssetGroup"))
  GUIDE: axis(dim(2), label("Mean Predicted probability"))
  GUIDE: legend(aesthetic(aesthetic.color.interior), label("Improved_Water"))
  GUIDE: text.title(label("Simple Line Mean of Predicted probability by AssetGroup by ",
    "Improved_Water"))
  GUIDE: text.footnote(label("Error Bars: 95% CI"))
  SCALE: cat(dim(1), include("1.00", "2.00", "3.00"))
  SCALE: linear(dim(2), include(0))
  SCALE: cat(aesthetic(aesthetic.color.interior), include("1.00"))
  ELEMENT: line(position(smooth.spline(AssetGroup*MEAN_PRE_1)), 
    color.interior(Improved_PipedWater), missing.wings())
END GPL.

* Export Output.
OUTPUT EXPORT
  /CONTENTS  EXPORT=ALL  LAYERS=PRINTSETTING  MODELVIEWS=PRINTSETTING
  /DOC  DOCUMENTFILE='C:\Users\senan\OneDrive\Desktop\Reading Material\SPSS DHS\Report_DHS.doc'
     NOTESCAPTIONS=YES  WIDETABLES=WRAP PAGEBREAKS=YES
     PAGESIZE=MM(215.89999999999998, 279.4)  TOPMARGIN=MM(25.4)  BOTTOMMARGIN=MM(25.400000000000006)    
     LEFTMARGIN=MM(25.4)  RIGHTMARGIN=MM(25.399999999999977).
