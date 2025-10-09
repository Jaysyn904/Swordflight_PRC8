void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_gnomehunt");
 object oMod=GetModule();

 SetLocalInt(oMod,"SCHNABARFOUND",2);
 GiveXPToCreature(oPC,nXP/6);
}
