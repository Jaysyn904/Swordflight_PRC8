void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));
 int nXP=GetJournalQuestExperience("j_pirabeB");
 object oPortA=GetObjectByTag("pl_ytport001");
 object oPortB=GetObjectByTag("pl_ytport002");
 location lCrewA=GetLocation(GetObjectByTag("wp_pirate010"));
 location lCrewB=GetLocation(GetObjectByTag("wp_pirate011"));
 location lCrewC=GetLocation(GetObjectByTag("wp_pirate012"));

 AssignCommand(oPC,JumpToLocation(lDest));
 GiveXPToCreature(oPC,nXP/2);
 SetLocalFloat(GetModule(),"MAINQUEST",1.5);
 AddJournalQuestEntry("j_pirateB",9,oPC);
 DestroyObject(GetObjectByTag("quord002"));
 CreateObject(OBJECT_TYPE_CREATURE,"valksailor001",lCrewA);
 CreateObject(OBJECT_TYPE_CREATURE,"quord001",lCrewB,FALSE,"quord003");
 CreateObject(OBJECT_TYPE_CREATURE,"valksailor001",lCrewC);
 DelayCommand(4.9,AssignCommand(oPortA,SpeakString("Soon after you return through this portal, it fades away, likely shut down from the other side.")));
 DestroyObject(oPortA,5.0);
 DestroyObject(oPortB,5.0);
}
