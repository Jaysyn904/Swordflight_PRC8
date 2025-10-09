void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_warehouse");

 if (nQuest < 1)
  SpeakString("You should speak with the Harbormaster before entering this structure.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
