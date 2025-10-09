void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oQrd=GetObjectByTag("quord001");
 object oSir=GetObjectByTag("valksailor004");
 object oSar=GetObjectByTag("valksailor005");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate");
 object oEncA=GetObjectByTag("enc_minotaur101");
 object oEncB=GetObjectByTag("enc_minotaur102");

 if (nQuest > 3)
   ExecuteScript("nw_g0_transition",OBJECT_SELF);

 else if (GetEncounterActive(oEncA) || GetEncounterActive(oEncB))
  AssignCommand(oPC,SpeakString("You should defeat the minotaurs here before continuing further."));

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN || GetAssociateType(oQrd) != ASSOCIATE_TYPE_HENCHMAN
     || GetAssociateType(oSir) != ASSOCIATE_TYPE_HENCHMAN || GetAssociateType(oSar) != ASSOCIATE_TYPE_HENCHMAN)
   AssignCommand(oPC,SpeakString("You should have all your henchmen with you before entering."));

  else
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
