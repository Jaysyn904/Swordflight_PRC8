void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_kaltrap001");
 location lSpwn=GetLocation(GetObjectByTag("wp_kalspwn001"));
 int nXP=GetJournalQuestExperience("j_kadzialetter");

 SetLocalInt(oPC,"PLANETRAP",FALSE);
 CreateObject(OBJECT_TYPE_CREATURE,"kalomas001",lSpwn);
 AssignCommand(oPC,JumpToObject(oJump));
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"You escape the planar trap");
}
