//Adjusts Alignment towards Law
void main()
{
 object oPC =  GetPCSpeaker();
 int nAlign=GetLawChaosValue(oPC);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
}
