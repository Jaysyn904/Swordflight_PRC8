void main()
{
 object oPC = GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==50 && nAlignB==50)
  {
   GiveXPToCreature(oPC,8);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral alignment.");
  }

 else if (nAlignA==50)
  {
   GiveXPToCreature(oPC,2);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral Good/Evil alignment.");
  }

 else if (nAlignB==50)
  {
   GiveXPToCreature(oPC,2);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral Law/Chaos alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,1);
}
