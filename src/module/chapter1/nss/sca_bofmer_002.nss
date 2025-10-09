void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewer1");
 int nXP=GetJournalQuestExperience("j_sewer1");
 //int nXPdead=nXP/2;
 object oBunglo=GetObjectByTag("bofmer002");
 object oJump=GetObjectByTag("bunglopt001");

 //Debugging, in case Bunglo somehow hasn't yet made it back to the inn
 if (GetTag(GetArea(oBunglo)) != "ShiftingSands001")
  {
   AssignCommand(oBunglo,ClearAllActions());
   AssignCommand(oBunglo,JumpToObject(oJump));
  }

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
