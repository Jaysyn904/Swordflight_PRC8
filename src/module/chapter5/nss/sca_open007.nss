void main()
{
 object oPC=GetPCSpeaker();

 SetLocked(OBJECT_SELF,FALSE);
 ActionOpenDoor(OBJECT_SELF);
 GiveXPToCreature(oPC,4+d4());
}
