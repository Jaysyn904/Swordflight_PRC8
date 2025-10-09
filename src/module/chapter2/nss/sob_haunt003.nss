void main()
{
 object oPC=GetFirstPC();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_haunt");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nJournal < 2 && nDone==FALSE)
  {
   PlaySound("as_pl_lafspook3");
   SpeakString("As you enter this room, you hear what sounds like a sinister laugh coming from within, despite that there seems to be no one here.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
