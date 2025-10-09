void main()
{
 int nUser = GetUserDefinedEventNumber();

 if(nUser == EVENT_PERCEIVE) // PERCEIVE
  {
   object oPC=GetLastPerceived();

   if (GetIsPC(oPC) && GetLocalInt(OBJECT_SELF,"PCTALK") < 1 && !IsInConversation(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF))
    {
     ClearAllActions();
     AssignCommand(oPC,ClearAllActions());
     ActionMoveToObject(oPC);
     ActionStartConversation(oPC);
    }
  }
}
