void main()
{
 object oPC = GetPCSpeaker();
 int nAlign=GetLawChaosValue(oPC);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
}
