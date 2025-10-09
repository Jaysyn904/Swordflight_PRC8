void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 object oDoor=GetObjectByTag("dr_firecom010");

 SendMessageToPC(oPC,"You have found some important information.");
 GiveXPToCreature(oPC,nXP);
 CreateItemOnObject("cfirenote001",oPC);
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
