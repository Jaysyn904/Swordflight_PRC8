void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_perform");

 if (nQuest < 3)
  SpeakString("You have a performance to put on, and probably should not wander all over the estate until it is completed.");

 else
  ExecuteScript("sob_jump002",OBJECT_SELF);
}
