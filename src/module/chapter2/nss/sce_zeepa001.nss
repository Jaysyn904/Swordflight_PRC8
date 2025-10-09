void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount < 2)
  {
   AddJournalQuestEntry("j_mirgob",4,oPC);
   AddJournalQuestEntry("j_dryad",1,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
