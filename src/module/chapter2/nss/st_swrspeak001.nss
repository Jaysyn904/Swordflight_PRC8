void main()
{
 object oRat=GetObjectByTag("specwererat101");
 object oPC=GetEnteringObject();
 int nTrap=GetLocalInt(GetArea(OBJECT_SELF),"RATTRAP");

 if (!GetIsPC(oPC))
  return;

 if (nTrap < 1 && !IsInConversation(oRat) && !GetIsInCombat(oRat))
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oRat,ClearAllActions());
   AssignCommand(oRat,ActionMoveToObject(oPC,TRUE));
   AssignCommand(oRat,ActionStartConversation(oPC));
  }
}
