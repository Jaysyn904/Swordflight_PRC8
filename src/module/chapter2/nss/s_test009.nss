void main()
{
 object oPC=GetFirstPC();
 location lPC=GetLocation(oPC);

 CreateObject(OBJECT_TYPE_CREATURE,"hamad001",lPC,TRUE);
}
