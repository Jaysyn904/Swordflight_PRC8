void main()
{
 object oPC=GetLastUsedBy();
 object oPillar=GetObjectByTag("pl_yngopillar001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_abyssD");
 int nXP=GetJournalQuestExperience("j_abyssD");

 if (nQuest > 2)
  SpeakString("This pillar has been deactivated. There is nothing more to be done with it.");

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetPlotFlag(oPillar,FALSE);
   SetLocalInt(oPillar,"PCTALK",2);
   AddJournalQuestEntry("j_abyssD",3,oPC);
   GiveXPToCreature(oPC,nXP/2);
  }
}
