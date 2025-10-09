//Adjusts alignment towards Lawful Evil
void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==0 && nAlignB==100)
  {
   GiveXPToCreature(oPC,12);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful evil alignment.");
  }

 else if (nAlignA==0)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 else if (nAlignB==100)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,2);
}
