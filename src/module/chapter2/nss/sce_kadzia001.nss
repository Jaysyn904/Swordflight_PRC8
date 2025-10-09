void main()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zefsword");
 object oDoor=GetNearestObjectByTag("dr_swrzekar002");
 object oMove=GetNearestObjectByTag("wp_kadziapt002");
 object oEncA=GetObjectByTag("enc_helmhorror101");
 object oEncB=GetObjectByTag("enc_fireelem102");
 object oEncC=GetObjectByTag("enc_fireelem103");
 object oEncD=GetObjectByTag("enc_fireelem104");
 object oEncE=GetObjectByTag("enc_magmampht103");
 object oEncF=GetObjectByTag("enc_magmampht104");
 object oGuard=GetObjectByTag("zekhorror101");
 location lJump=GetLocation(GetObjectByTag("wp_zefsword001"));
 object oPort=GetObjectByTag("pl_zekport001");
 object oGateA=GetObjectByTag("dr_zekar202");
 object oGateB=GetObjectByTag("dr_zekar203");
 object oServant=GetObjectByTag("zekarservant101");

 if (nTalk==2)
  {
   CreateItemOnObject("nw_it_sparscr112",oPC,1);
   AddJournalQuestEntry("j_zefsword",3,oPC);
   AddJournalQuestEntry("j_zektrap",1,oPC);
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   SetEncounterActive(TRUE,oEncC);
   SetEncounterActive(TRUE,oEncD);
   SetEncounterActive(TRUE,oEncE);
   SetEncounterActive(TRUE,oEncF);
   SetLocalInt(oPort,"PCTALK",2);
   AssignCommand(oGuard,JumpToLocation(lJump));
   DestroyObject(oServant);
   ActionInteractObject(oDoor);
   PlaySound("gui_picklockopen");
   SetLocked(oDoor,FALSE);
   SetLocked(oGateA,FALSE);
   SetLocked(oGateB,FALSE);
   ActionMoveToObject(oMove);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
