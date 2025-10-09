void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("ACnote004");
 location lJump=GetLocation(oJump);

 AssignCommand(oPC, JumpToLocation(lJump));
}
