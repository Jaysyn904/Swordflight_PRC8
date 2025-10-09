void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_runelair002");

 AssignCommand(oPC,JumpToObject(oJump));
}
