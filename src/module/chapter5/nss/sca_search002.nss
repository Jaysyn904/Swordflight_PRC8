void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");

 CreateItemOnObject(sItem,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
