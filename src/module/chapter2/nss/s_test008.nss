void main()
{
 object oPC=GetFirstPC();
 location lPC=GetLocation(oPC);

 object oKel=CreateObject(OBJECT_TYPE_CREATURE,"ishadin001",lPC,TRUE);
 object oChel=CreateObject(OBJECT_TYPE_CREATURE,"chelys001",lPC,TRUE);
 object oSnaj=CreateObject(OBJECT_TYPE_CREATURE,"snajagh001",lPC,TRUE);
 object oTalu=CreateObject(OBJECT_TYPE_CREATURE,"talu001",lPC,TRUE);

 SetLocalInt(oKel,"PCTALK",2);
 SetLocalInt(oChel,"PCTALK",2);
 SetLocalInt(oSnaj,"PCTALK",2);
 SetLocalInt(oTalu,"PCTALK",2);
}
