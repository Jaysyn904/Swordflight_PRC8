void main()
{
 object oPC=GetClickingObject();
 object oNierva=GetObjectByTag("nierva001");
 int nAsc=GetAssociateType(oNierva);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");

 if (nQuest==5 || nQuest > 6)
  {
   if (nAsc==ASSOCIATE_TYPE_HENCHMAN && nQuest > 8 && nQuest < 11)
    {
     SpeakString("You should speak to Nierva before leaving.");
     //AssignCommand(oNierva,ActionStartConversation(oPC));
    }

   else if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
    {
     ActionStartConversation(oPC);
    }

   else
    ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }


 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
