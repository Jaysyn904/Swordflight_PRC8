void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"DETECTDONE");

 if (nDone==TRUE)
  return;

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);

 if (nAlignA==100 && nAlignB==100)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful good alignment.");
  }

 else if (nAlignA==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 else if (nAlignB==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful alignment.");
  }

 SendMessageToPC(oPC,"You employed your Paladin powers.");
 GiveXPToCreature(oPC,88);
 SetLocalInt(OBJECT_SELF,"DETECTDONE",TRUE);
}
