void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 SetLocked(OBJECT_SELF,FALSE);
 GiveXPToCreature(oPC,nXP);
}
