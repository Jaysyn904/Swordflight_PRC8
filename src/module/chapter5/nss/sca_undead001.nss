void main()
{
 object oPC=GetPCSpeaker();
 object oCoffin=GetNearestObjectByTag("pl_tombmove001");
 location lMove=GetLocation(oCoffin);

 AssignCommand(OBJECT_SELF,ActionMoveToLocation(lMove));
 GiveXPToCreature(oPC,265);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 DestroyObject(OBJECT_SELF,5.0);
}
