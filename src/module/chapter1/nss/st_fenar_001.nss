void main()
{
 object oNPC=GetObjectByTag("Fenar01");
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetLocalInt(oNPC,"PCTALK")==FALSE &&!IsInConversation(oNPC))
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   AssignCommand(oNPC,ClearAllActions());
   AssignCommand(oNPC,ActionMoveToObject(oPC,TRUE));
   AssignCommand(oNPC,ActionStartConversation(oPC));
  }
}
