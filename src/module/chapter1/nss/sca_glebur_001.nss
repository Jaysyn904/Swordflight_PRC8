void main()
{
 int nXP=GetJournalQuestExperience("j_advice");
 GiveXPToCreature(GetPCSpeaker(),nXP);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",1);
}
