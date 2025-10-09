void main()
{
 object oPC=GetPCSpeaker();
 object oPaper=GetItemPossessedBy(oPC,"militarypaper001");
 int nXP=GetJournalQuestExperience("j_evilarmy");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");

 if (!GetIsObjectValid(oPaper))
  {
   ActionPauseConversation();
   SpeakString("What papaers? What are you talking about?");
  }

 else
  {
   GiveXPToCreature(oPC,nXP/2);
   AddJournalQuestEntry("j_evilarmy",3,oPC);
   DestroyObject(oPaper);
  }

 if (nKhach==1)
  {
   SetLocalInt(oAgent,"REPORT",FALSE);
  }
}
