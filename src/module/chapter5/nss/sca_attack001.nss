void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;

 AssignCommand(oPC,ActionAttack(oSelf));
}
