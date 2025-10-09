void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_arnsar");
 object oDoor=GetObjectByTag("dr_arnsar014");
 object oSparkA=GetObjectByTag("sparkblue101");
 object oSparkB=GetObjectByTag("sparkblue102");

 DestroyObject(oDoor);
 DestroyObject(oSparkA);
 DestroyObject(oSparkB);
 SendMessageToPC(oPC,"You have destroyed a magical power source.");
 GiveXPToCreature(oPC,nXP/5);
}
