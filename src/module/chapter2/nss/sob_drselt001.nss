void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_seltemple");

 if (nQuest < 1)
  SpeakString("Looking past this doorway, you see a number of alleyways behind the temple. You cannot think of any particular reason why you should go there.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
