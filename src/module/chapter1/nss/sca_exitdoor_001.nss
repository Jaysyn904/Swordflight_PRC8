void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("ruindoormark012");
 location lJump=GetLocation(oJump);

 AssignCommand(oPC, JumpToLocation(lJump));
}
