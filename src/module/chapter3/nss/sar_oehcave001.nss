void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 int nLevel=GetHitDice(oPC);
 int nXP=GetLocalInt(OBJECT_SELF,"FINDREWARD");
 int nReward=nXP/nLevel;

 GiveXPToCreature(oPC,nReward);
 SendMessageToPC(oPC,"You have found a hidden area.");
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
