void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 object oRotheA=GetObjectByTag("rothe101");
 object oRotheB=GetObjectByTag("rothe102");
 object oRotheC=GetObjectByTag("rothe103");

 if (nCount==2)
  {
   AssignCommand(oRotheA,ActionMoveToObject(oDoor));
   DestroyObject(oRotheA,3.0);
   AssignCommand(oRotheB,ActionMoveToObject(oDoor));
   DestroyObject(oRotheB,3.0);
   AssignCommand(oRotheC,ActionMoveToObject(oDoor));
   DestroyObject(oRotheC,3.0);
   SendMessageToPC(oPC,"You freed some Deep Rothe.");
   GiveXPToCreature(oPC,100);
  }
}
