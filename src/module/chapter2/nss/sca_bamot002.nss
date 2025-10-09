void main()
{
 object oPC=GetPCSpeaker();
 object oPackage=GetItemPossessedBy(oPC,"tqpackage001");
 int nXP=GetJournalQuestExperience("j_bamot");
 object oMerchant=GetObjectByTag("tqmerchant001");
 object oWagon=GetObjectByTag("tqwagon001");
 object oDoor=GetObjectByTag("dr_tmplqst002");

 if (!GetIsObjectValid(oPackage))
  {
   ActionPauseConversation();
   SpeakString("Where's the package?");
  }

 DestroyObject(oPackage);
 DestroyObject(oMerchant);
 DestroyObject(oWagon);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (GetIsOpen(oDoor))
  AssignCommand(oDoor,ActionCloseDoor(oDoor));
}
