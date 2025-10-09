void main()
{
 object oPC=GetPCSpeaker();
 object oRingPC=GetItemPossessedBy(oPC,"garadring001");
 object oRingG=GetItemPossessedBy(OBJECT_SELF,"garadring001");
 int nXP=GetJournalQuestExperience("j_zartrain");

 if (!GetIsObjectValid(oRingPC))
  {
   SpeakString("Where is the ring?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oRingPC);
   GiveXPToCreature(oPC,nXP/5);
   ActionEquipItem(oRingG,INVENTORY_SLOT_RIGHTRING);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
