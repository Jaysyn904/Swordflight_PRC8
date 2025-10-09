void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_kaltrap001");
 int nXP=GetJournalQuestExperience("j_zektrap");

 SetLocalInt(oPC,"PLANETRAP",FALSE);
 AssignCommand(oPC,JumpToObject(oJump));
 AddJournalQuestEntry("j_zektrap",3,oPC);
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"You escape the planar trap");
}
