//For using Detect Evil of other special paladin powers, adjusts Alignment towards Lawful Good & gives bonus XP
void main()
{
 object oPC = GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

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


 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
 GiveXPToCreature(oPC,150);
}
