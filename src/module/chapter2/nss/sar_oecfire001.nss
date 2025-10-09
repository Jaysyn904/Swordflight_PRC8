void main()
{
 object oPC=GetEnteringObject();
 int nXP=GetJournalQuestExperience("j_swamp");
 object oHamad=GetObjectByTag("hamad001");
 object oDash=GetObjectByTag("dashar001");
 object oJal=GetObjectByTag("jalar001");
 location lJumpA=GetLocation(GetObjectByTag("wp_hamadpt001"));
 location lJumpB=GetLocation(GetObjectByTag("wp_jalarpt002"));

 if (!GetIsPC(oPC))
  return;

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return;

 SetLocalInt(oHamad,"PCTALK",2);
 SetLocalInt(oJal,"PCTALK",3);
 DestroyObject(oDash);
 AssignCommand(oHamad,JumpToLocation(lJumpA));
 AssignCommand(oJal,JumpToLocation(lJumpB));
 AddJournalQuestEntry("j_swamp",8,oPC);
 SendMessageToPC(oPC,"You have penetrated the base of the Consuming Fire Order.");
 GiveXPToCreature(oPC,nXP/5);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
