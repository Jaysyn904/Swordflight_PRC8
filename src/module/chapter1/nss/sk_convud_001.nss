void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
    {
        object oPC=GetFirstPC();
        int nCombat=GetIsInCombat(OBJECT_SELF);
        int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

        if (nCombat==FALSE && !IsInConversation(OBJECT_SELF) && nTalk==FALSE)
        {
         ClearAllActions();
         AssignCommand(oPC,ClearAllActions(TRUE));
         ActionMoveToObject(oPC,TRUE);
         ActionStartConversation(oPC);
        }
     }
}
