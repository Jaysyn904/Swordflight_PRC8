void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_kenemen");
 object oNote=GetObjectByTag("wp_swrmap001");

 GiveXPToCreature(oPC,nXP);
 CreateItemOnObject("sewermap001",oPC);
 AddJournalQuestEntry("j_kenemen",8,oPC);
 AddJournalQuestEntry("j_swrtrs",1,oPC);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
