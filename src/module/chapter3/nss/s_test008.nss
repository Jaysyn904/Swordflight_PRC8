//Debugging Script - jump PC to final area if something goes wrong w/script in battle
void main()
{
 object oPC=GetFirstPC();
 object oJump=GetObjectByTag("wp_valkpt006");

 AssignCommand(oPC,JumpToObject(oJump));
}
