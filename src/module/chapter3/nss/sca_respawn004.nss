void main()
{
 object oPC=GetPCSpeaker();
 location lPort=GetLocation(GetObjectByTag("wp_respawn002"));

 AssignCommand(oPC,JumpToLocation(lPort));
 AddJournalQuestEntry("j_airbattle",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
