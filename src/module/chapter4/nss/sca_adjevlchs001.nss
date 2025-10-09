//Adjusts alignments towards Chaotic Evil
void main()
{
 object oPC = GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==0 && nAlignB==0)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic evil alignment.");
  }

 else if (nAlignA==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 else if (nAlignB==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
}
