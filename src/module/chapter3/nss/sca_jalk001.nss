void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_yuanti001");
 object oNote=GetObjectByTag("wp_yuanti001");
 int nXP=GetJournalQuestExperience("j_yuanti");

 SetMapPinEnabled(oNote,1);
 SetLocked(oDoor,FALSE);
 GiveXPToCreature(oPC,nXP/6);
 SendMessageToPC(oPC,"You have learned of a Yuan-Ti infiltration and been given the opportunity to eliminate it.");
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
