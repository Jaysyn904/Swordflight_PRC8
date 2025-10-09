void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SetLocked(OBJECT_SELF,FALSE);
 ActionOpenDoor(OBJECT_SELF);
 GiveXPToCreature(oPC,nXP);
}
