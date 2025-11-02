void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 int nXP=GetJournalQuestExperience("j_illusion");
 location lJump=GetLocation(GetObjectByTag("wp_illusion002"));

 AddJournalQuestEntry("j_illusion",2,oPC);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(oArea,"ILLUSION",3);
 AssignCommand(oPC,JumpToLocation(lJump));
}
