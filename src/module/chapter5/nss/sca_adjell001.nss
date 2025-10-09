void main()
{
 object oPC = GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nAlignA==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

 if (nAlignB==ALIGNMENT_LAWFUL)
  AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
}
