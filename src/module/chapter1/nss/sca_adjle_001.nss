//adjusts alignment in the direction of both law and evil

void main()
{
 object oPC = GetPCSpeaker();
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
}
