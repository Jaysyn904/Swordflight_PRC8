//Ladder transports PC if conditions are met.

void main()
{
 object oPC=GetLastUsedBy();
 object oZar=GetNearestObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oJumpA=GetObjectByTag("wp_valkpt002");
 object oJumpB=GetObjectByTag("wp_valkpt003");

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you before interacting with this object.");

 else if (fQuest >= 1.5)
  SpeakString("You have no reason to go up on deck at this time.");

 else if (nQuest > 2 && nQuest < 10)
  AssignCommand(oPC,JumpToObject(oJumpB));

 else
  AssignCommand(oPC,JumpToObject(oJumpA));

 //ExecuteScript("x0_o2_use_portal",OBJECT_SELF);
}
