void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oArb=GetObjectByTag("pl_arbalest001");

 if (nTalk < 1)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArb,"PCTALK",1);
   AddJournalQuestEntry("j_fortpaper",1,oPC);
  }
}
