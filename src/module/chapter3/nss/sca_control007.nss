void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_catcave009");

 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 GiveXPToCreature(oPC,100);
}
