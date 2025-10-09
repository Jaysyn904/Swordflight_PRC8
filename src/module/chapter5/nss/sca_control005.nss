void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_abyss003");
 object oDeva=GetObjectByTag("deva202");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_deva");
 int nXP=GetJournalQuestExperience("j_deva");
 effect eVis=EffectVisualEffect(VFX_IMP_KNOCK);

 SetLocked(oDoor,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oDoor);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(oDeva,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 DelayCommand(0.1,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
 SetLocalInt(GetModule(),"TELUMAR",2);

 if (nQuest==1)
  AddJournalQuestEntry("j_deva",2,oPC);

 else
  AddJournalQuestEntry("j_deva",3,oPC);
}
