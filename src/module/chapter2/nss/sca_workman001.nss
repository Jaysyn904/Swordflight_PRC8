void main()
{
 object oPC=GetPCSpeaker();
 object oHammer=GetItemPossessedBy(oPC,"simplehammer001");
 object oChisel=GetItemPossessedBy(oPC,"chisel001");
 int nReward=GetJournalQuestExperience("j_worktool");

 if (GetIsObjectValid(oHammer) && GetIsObjectValid(oChisel))
  {
   DestroyObject(oHammer);
   DestroyObject(oChisel);
   GiveXPToCreature(oPC,nReward);
   GiveGoldToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"GOLDTAKE",nReward);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("Where are my tools?");
  }
}
