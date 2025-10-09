void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(oPC);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);

 SendMessageToPC(oPC,"This dangerous defensive device has been destroyed.");
 GiveXPToCreature(oPC,125);
 SetLocalInt(oArea,"ORBSTAT"+sID,0);
}
