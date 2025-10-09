void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_abyssE");
 int nXP=GetJournalQuestExperience("j_abyssE");
 int nCount=GetLocalInt(GetModule(),"ORCUSCOUNT");

 if (!GetIsPC(oPC))
  return;

 else
  {
   if (nQuest < 2 && nCount > 4)
    {
     GiveXPToCreature(oPC,nXP);
     AddJournalQuestEntry("j_abyssE",2,oPC);
    }

   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
