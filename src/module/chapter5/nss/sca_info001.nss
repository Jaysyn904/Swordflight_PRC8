void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SendMessageToPC(oPC,"You uncovered some interesting information.");
 GiveXPToCreature(oPC,nXP);
}
