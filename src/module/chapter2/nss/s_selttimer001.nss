void main()
{
 object oPC=GetFirstPC();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_seltemple");
 object oCrate=GetObjectByTag("pl_seltcrate001");
 int nCount=GetLocalInt(oCrate,"TIMECOUNT");

 if (nQuest != 2)
  return;

 if (nCount < 1)
  {
   SetLocalInt(oCrate,"TIMECOUNT",1);
   FloatingTextStringOnCreature("You are running out of time to find the vandal.",oPC);
   DelayCommand(60.0,ExecuteScript("s_selttimer001",oCrate));
  }

 else
  {
   FloatingTextStringOnCreature("You have taken too long to find the vandal. He has gotten away.",oPC);
   AddJournalQuestEntry("j_seltemple",3,oPC);
  }
}
