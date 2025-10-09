void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_vitiare");
 int nReward=(nXP/3)+80;

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 AddJournalQuestEntry("j_vitiare",6,oPC);
 SendMessageToPC(oPC,"You have learned the location of Vitiar's hideout.");
 GiveXPToCreature(oPC,nReward);
}
