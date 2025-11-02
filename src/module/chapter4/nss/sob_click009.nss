void main()
{
 object oPC=GetClickingObject();
 location lJump=GetLocation(GetObjectByTag("wp_dr_mflayer054"));
 int nXP=GetJournalQuestExperience("j_illusion");

 AddJournalQuestEntry("j_illusion",4,oPC);
 GiveXPToCreature(oPC,nXP);
 AssignCommand(oPC,JumpToLocation(lJump));
}
