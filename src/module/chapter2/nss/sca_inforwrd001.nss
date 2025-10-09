void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SendMessageToPC(oPC,"You have found some information.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
