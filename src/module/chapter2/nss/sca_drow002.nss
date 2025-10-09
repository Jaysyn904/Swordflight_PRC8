void main()
{
 object oPC=GetPCSpeaker();
 object oDrowA=GetObjectByTag("drow101");
 object oDrowB=GetObjectByTag("drow102");
 object oDrowC=GetObjectByTag("drow103");
 object oDrowD=GetObjectByTag("drow104");
 object oDrowE=GetObjectByTag("drow105");
 object oDrowF=GetObjectByTag("drow106");

 DestroyObject(GetItemPossessedBy(OBJECT_SELF,"drowwhip004"));
 DestroyObject(GetItemPossessedBy(oDrowD,"drowdualblade001"));
 CreateItemOnObject("drowwhip004",oPC);
 CreateItemOnObject("drowdualblade001",oPC);
 GiveXPToCreature(oPC,200);
}
