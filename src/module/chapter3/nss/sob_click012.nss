void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dryad");

 if (nQuest < 1)
  SpeakString("You should speak to the dryad before proceeding.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
