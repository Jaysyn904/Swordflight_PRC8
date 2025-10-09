void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  {
   AddJournalQuestEntry("j_raythan",2,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
