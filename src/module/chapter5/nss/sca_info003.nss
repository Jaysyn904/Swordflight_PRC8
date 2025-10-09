void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nDone=GetLocalInt(OBJECT_SELF,"INFODONE");
 object oArea=GetArea(OBJECT_SELF);

 if (nDone > 0)
  return;

 SendMessageToPC(oPC,"You uncovered some interesting information.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(oArea,"INFODONE",nDone+1);
}
