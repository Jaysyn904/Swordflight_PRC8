void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_swamp");

 if (nQuest < 2)
  SpeakString("You should talk to General Jra'ein before proceeding further");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
