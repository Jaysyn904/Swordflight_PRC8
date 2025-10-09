//Adjusts alignments towards Chaotic Evil, with no experience boost (b/c endlessly repeateable)
void main()
{
 object oPC = GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
}
