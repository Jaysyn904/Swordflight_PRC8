void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_imp");

 SendMessageToPC(oPC,"You have saved Taras from the horde of imps assaulting his house.");
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(GetArea(OBJECT_SELF),"IMPDONE",TRUE);
}
