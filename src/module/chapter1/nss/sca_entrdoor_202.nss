void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("ruindoormark002");
 location lJump=GetLocation(oJump);

 AssignCommand(oPC, JumpToLocation(lJump));
}
