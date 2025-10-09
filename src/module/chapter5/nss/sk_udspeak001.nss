void main()
{
 int nEvent=GetUserDefinedEventNumber();
 object oPC=GetLastPerceived();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nEvent==1002) //On Perceive Event
  {
   if (GetIsPC(oPC) && nTalk < 2 && !IsInConversation(OBJECT_SELF) && !GetIsInCombat(OBJECT_SELF))
    {
     ClearAllActions();
     AssignCommand(oPC,ClearAllActions());
     ActionMoveToObject(oPC,TRUE);
     ActionStartConversation(oPC);
    }
  }
}
