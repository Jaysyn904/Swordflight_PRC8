void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 GiveXPToCreature(oPC,nXP);
 ActionMoveAwayFromObject(oPC,TRUE,10.0);
 DestroyObject(OBJECT_SELF,3.0);
}
