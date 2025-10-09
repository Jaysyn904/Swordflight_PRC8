//Adjusts Alignment towards Neutral Evil
void main()
{
 object oPC = GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

 if (nAlignB > 50)
  {
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
  }

 else if (nAlignB < 50)
  {
   AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
  }

 if (nAlignA==0 && nAlignB==50)
  {
   GiveXPToCreature(oPC,8);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral evil alignment.");
  }

 else if (nAlignB==50)
  {
   GiveXPToCreature(oPC,4);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral alignment.");
  }

 else if (nAlignA==0)
  {
   GiveXPToCreature(oPC,4);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }
}
