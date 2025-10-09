void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 CreateItemOnObject("nw_it_mglove024",oPC); //Gloves of the Long Death +4
 GiveXPToCreature(oPC,40);

 if (nAlignA==ALIGNMENT_GOOD)
  {
   SendMessageToPC(oPC,"You are prepared to go outside the law to fight evil.");
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
  }

 else if (nAlignB==ALIGNMENT_LAWFUL)
  {
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
  }
}
