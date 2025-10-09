void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
    {
        object oPC=GetFirstPC();
        int iCombat = GetIsInCombat(OBJECT_SELF);
        int iRat=GetLocalInt(GetModule(),"RATPLOT");
        if (iCombat==FALSE && !IsInConversation(OBJECT_SELF) && iRat < 4)
        {
         AssignCommand(oPC,ClearAllActions());
         ActionMoveToObject(oPC,TRUE);
         ActionStartConversation(oPC);
        }
     }
}
