//Make PC read the description on a placeable when he interacts with it, in this case only if it is locked.
void main()
{
 object oPC=GetLastUsedBy();
 object oExamine=OBJECT_SELF;

 if (GetLocked(OBJECT_SELF))
   AssignCommand(oPC,ActionExamine(oExamine));
}
