void main()
{
 object oPC=GetClickingObject();
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomehunt");
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"CONVODONE");

 if (nQuestA < 1 || nQuestB < 1)
  SpeakString("You may want to speak to everyone here before going further.");

 else if (nAsc != ASSOCIATE_TYPE_HENCHMAN && nDone==FALSE)
  SpeakString("You should make sure to have Zarala with you before proceeding.");

 else if (nDone==FALSE)
  {
   SetLocalInt(oArea,"CONVODONE",TRUE);
   ActionStartConversation(oPC);
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
