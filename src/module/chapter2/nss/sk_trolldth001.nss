

void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_troll");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_troll");

 if (nQuest==1)
  {
   if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
    AddJournalQuestEntry("j_troll",2,oPC);

   else
    AddJournalQuestEntry("j_troll",3,oPC);
  }

 GiveXPToCreature(oPC,nXP/4);
 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
