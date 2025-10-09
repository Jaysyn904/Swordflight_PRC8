void main()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 CreateItemOnObject(sTag,oPC);
 GiveXPToCreature(oPC,nXP);
}
