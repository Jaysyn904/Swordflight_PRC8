void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beetle");

 if (nQuest < 2)
  SpeakString("You should speak with Quintob before entering this structure.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
