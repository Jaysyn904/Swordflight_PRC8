//Adjusts alignment for lawless (either neutral or chaotic) evil
void main()
{
 object oPC = GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

 if (GetAlignmentLawChaos(oPC)==ALIGNMENT_LAWFUL)
  {
    AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
  }
}
