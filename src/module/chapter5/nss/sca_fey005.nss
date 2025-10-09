void main()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"sdruidring001");
 int nXP=GetJournalQuestExperience("j_fey");

 if (!GetIsObjectValid(oRing))
  {
   ActionPauseConversation();
   SpeakString("Where is the ring?");
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"DISCOUNT",1);
   //CreateItemOnObject("toughamulet005",oPC);
   CreateItemOnObject("x2_it_mneck006",oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
