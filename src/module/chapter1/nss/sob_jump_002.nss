void main()
{
 object oPC=GetClickingObject();
 object oJump=GetObjectByTag("ruindoormark001");

 AssignCommand(oPC,JumpToObject(oJump));
}
