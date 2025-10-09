void main()
{
 object oPC=GetPCSpeaker();
 object oPspwnA=GetObjectByTag("wp_gobport004");
 object oPspwnB=GetObjectByTag("wp_gobport005");
 int nXP=50;

 if (GetLocalInt(OBJECT_SELF,"PCTALK") > 0)
  {
   nXP=25;
  }

 GiveXPToCreature(oPC,nXP);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_gobport004",GetLocation(oPspwnA),TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_gobport005",GetLocation(oPspwnB),TRUE);
 SetMapPinEnabled(oPspwnA,1);
 SetMapPinEnabled(oPspwnB,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 DestroyObject(OBJECT_SELF,1.0);
}
