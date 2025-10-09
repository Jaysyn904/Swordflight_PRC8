//Adjusts PC's alignment in the direction of evil and neutrality.
//Usu. done for displaying greedy and self-interested (i.e. neutral evil) motivations.

void main()
{
 object oPC=GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

  if (GetAlignmentLawChaos(oPC) > 50)
     {
      AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
     }

 if (GetAlignmentLawChaos(oPC)==ALIGNMENT_LAWFUL)
     {
      AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
     }

 else if (GetAlignmentLawChaos(oPC)==ALIGNMENT_CHAOTIC)
     {
      AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
     }
}
