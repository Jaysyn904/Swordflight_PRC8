void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dog");

 if (nQuest < 1)
  SpeakString("Perhaps you should explore more and speak to people before proceeding further.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
