void main()
{
 object oPC=GetPCSpeaker();
 object oCoffin=GetNearestObjectByTag("ramurgcoffin001");

 AssignCommand(OBJECT_SELF,ActionMoveToObject(oCoffin));
 DestroyObject(OBJECT_SELF,2.0);
 SendMessageToPC(oPC,"You avoided an unnecessary fight.");
 GiveXPToCreature(oPC,150);
}
