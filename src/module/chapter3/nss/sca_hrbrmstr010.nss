void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_hrbrship");
 object oNote=GetObjectByTag("wp_raythan001");
 object oDoor=GetObjectByTag("dr_raythan001");

 GiveGoldToCreature(oPC,750);
 GiveXPToCreature(oPC,nXP);
 AddJournalQuestEntry("j_hrbrship",7,oPC);
 AddJournalQuestEntry("j_raythan",1,oPC);
 SetMapPinEnabled(oNote,1);
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
