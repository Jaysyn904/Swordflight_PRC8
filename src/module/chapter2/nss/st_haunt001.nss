void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   DelayCommand(4.0,FloatingTextStringOnCreature("The second story does not seem to be in the same house as the first. It is not ruined and decrepit at all, and aside from the unnatural darkness no reason to suppose someone is not living there.",oPC));
   //AddJournalQuestEntry("j_haunt",2,oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
