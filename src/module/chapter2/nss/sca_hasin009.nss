void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_hasin009");

 AssignCommand(oPC,JumpToObject(oJump));
}
