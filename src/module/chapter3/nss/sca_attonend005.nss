//Doesn't work?
void main()
{
 object oPC=GetPCSpeaker();

 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oPC,ActionAttack(OBJECT_SELF));
}
