void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"BBCOUNT");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nXP=GetJournalQuestExperience("j_beholdband");

 if (nCount==3 && nTalk < 2)
  {
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_beholdband",5,oPC);
   AddJournalQuestEntry("j_escapeA",1,oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
