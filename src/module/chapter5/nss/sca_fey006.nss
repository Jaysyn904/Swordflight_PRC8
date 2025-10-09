void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_fey");

 SetLocalInt(GetModule(),"DRYADATTACK",2);
 GiveXPToCreature(oPC,nXP/6);
}
