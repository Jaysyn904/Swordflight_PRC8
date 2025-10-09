void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("camppoint002");
 location lJump=GetLocation(oJump);

 AssignCommand(oPC, JumpToLocation(lJump));
}
