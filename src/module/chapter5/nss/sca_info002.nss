void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nDone=GetLocalInt(OBJECT_SELF,"INFODONE");

 if (nDone==TRUE)
  return;

 SendMessageToPC(oPC,"You uncovered some interesting information.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"INFODONE",TRUE);
}
