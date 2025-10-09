void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);

 SendMessageToPC(oPC,"You acted prudently to eliminate a potential threat.");
 GiveXPToCreature(oPC,500);
}
