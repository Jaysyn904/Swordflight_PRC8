void main()
{
 object oPC=GetFirstPC();
 location lPC=GetLocation(oPC);

 CreateObject(OBJECT_TYPE_CREATURE,"chelys001",lPC);
 CreateObject(OBJECT_TYPE_CREATURE,"korzob001",lPC);
 CreateObject(OBJECT_TYPE_CREATURE,"broadfoot002",lPC);
}
