void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("ruinentrance007");
 location lJump=GetLocation(oJump);

 AssignCommand(oPC, JumpToLocation(lJump));
}
