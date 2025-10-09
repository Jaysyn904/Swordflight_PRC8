//Make PC read the description on a placeable when he interacts with it
void main()
{
 object oPC=GetLastUsedBy();
 object oExamine=OBJECT_SELF;

 AssignCommand(oPC,ActionExamine(oExamine));
}
