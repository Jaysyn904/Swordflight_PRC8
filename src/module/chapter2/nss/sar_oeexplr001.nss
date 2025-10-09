void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nXP=500/nLevel;
 int nDone=GetLocalInt(OBJECT_SELF,"FINDDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SendMessageToPC(oPC,"Your explorations have brought you to an interesting new region.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"FINDDONE",TRUE);
}
