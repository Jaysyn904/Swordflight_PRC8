void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);

 SendMessageToPC(oPC,"You have acted as a Harper.");
 GiveXPToCreature(oPC,25);

 if (nAlign==ALIGNMENT_EVIL)
  AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
}
