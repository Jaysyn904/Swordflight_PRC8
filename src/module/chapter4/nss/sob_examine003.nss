//Have player read a door's description upon failing to open it.
void main()
{
 object oPC=GetClickingObject();
 object oExamine=OBJECT_SELF;

 AssignCommand(oPC,ActionExamine(oExamine));
}
