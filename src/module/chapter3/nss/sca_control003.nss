void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dryad");
 int nAlign=GetAlignmentGoodEvil(oPC);
 object oDryad=GetNearestObjectByTag("dryad002");
 object oDoor=GetObjectByTag("dr_catcave005");
 location lDryad=GetLocation(GetObjectByTag("wp_dryad002"));

 GiveXPToCreature(oPC,nXP/6);
 //SignalEvent(GetArea(OBJECT_SELF),EventUserDefined(100));
 SignalEvent(OBJECT_SELF,EventUserDefined(100));
 SetLocalInt(GetModule(),"DRYADQUEST",2);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 AssignCommand(oDryad,SpeakString("Oh, thank you! That opened the door to this prison. Now I can escape."));
 DelayCommand(1.0,AssignCommand(oDryad,ActionMoveToObject(oDoor,TRUE)));
 DestroyObject(oDryad,5.0);
 CreateObject(OBJECT_TYPE_CREATURE,"dryad002",lDryad);

 if (nAlign==ALIGNMENT_EVIL)
  {
   AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
   FloatingTextStringOnCreature("Your decision has made you more good.",oPC);
  }
}
