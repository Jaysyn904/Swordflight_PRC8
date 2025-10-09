void main()
{
 object oPC=GetClickingObject();

 AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("camppoint001"))));
}
