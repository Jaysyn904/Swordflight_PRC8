void main()
{
 object oPC=GetPCSpeaker();
 //object oJump=GetObjectByTag("wp_dr_udarkd001");
 object oJump=GetObjectByTag("wp_zekcut016");

 AssignCommand(oPC,JumpToObject(oJump));
 AddJournalQuestEntry("j_escapeB",2,oPC);
 AddJournalQuestEntry("j_escapeA",3,oPC);
}
