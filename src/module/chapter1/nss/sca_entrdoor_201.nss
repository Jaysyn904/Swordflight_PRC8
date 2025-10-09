void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("ruindoormark004");
 location lJump=GetLocation(oJump);

 AssignCommand(oPC, JumpToLocation(lJump));
}
