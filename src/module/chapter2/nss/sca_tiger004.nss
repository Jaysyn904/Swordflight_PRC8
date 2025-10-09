void main()
{
 object oPC=GetPCSpeaker();
 object oTiger=GetObjectByTag("diretiger101");
 location lJump=GetLocation(GetObjectByTag("wp_tigerpoint001"));
 object oDoor=GetObjectByTag("dr_ship103");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_animalship");
 int nXP=GetJournalQuestExperience("j_animalship");
 object oDagger=GetItemPossessedBy(oPC,"tigerdagger101");
 effect eSleep=ExtraordinaryEffect(EffectSleep());
 effect eSnore=EffectVisualEffect(VFX_IMP_SLEEP);

 if (!GetIsObjectValid(oDagger))
  {
   ActionPauseConversation();
   SpeakString("Where is the dagger?");
   return;
  }

 //Unfortunately it appears sleeping creatures cannot be jumped.
 /*if (GetLocalInt(oTiger,"PCTALK") < 1)
  {
   AssignCommand(oTiger,JumpToLocation(lJump));
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
  }*/

 if (GetLocalInt(oTiger,"PCTALK") < 1)
  {
   object oNewTiger=CreateObject(OBJECT_TYPE_CREATURE,"diretiger101",lJump);

   DestroyObject(oTiger);
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSleep,oNewTiger);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSnore,oNewTiger);
   SetPlotFlag(oNewTiger,TRUE);
  }

 else
  {
   SetPlotFlag(oTiger,TRUE);
  }

 if (nJournal==3)
  {
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,500);
  }

 else
  {
   GiveXPToCreature(oPC,nXP/2);
  }

 AddJournalQuestEntry("j_animalship",5,oPC);
 DestroyObject(oDagger);
 CreateItemOnObject("dogrod001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
