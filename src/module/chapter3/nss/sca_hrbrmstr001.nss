void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 int nXP=GetJournalQuestExperience("j_warehouse");
 object oDoor=GetObjectByTag("dr_dalt001");
 object oNote=GetObjectByTag("wp_daltnote001");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP);
 SetLocked(oDoor,FALSE);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
