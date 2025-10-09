//adjusts alignment in the direction of both law and evil.
//Set Local Integer indicating this path was chosen.

void main()
{
 object oPC = GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
 SetLocalInt(OBJECT_SELF,"LAWEVIL",TRUE);
}
