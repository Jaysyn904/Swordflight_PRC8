void main()
{
 object oPC=GetPCSpeaker();
 //int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband");
 object oBBA=GetItemPossessedBy(oPC,"beholdband001");
 object oBBB=GetItemPossessedBy(oPC,"beholdband002");
 object oBBC=GetItemPossessedBy(oPC,"beholdband003");
 int nCount=GetLocalInt(OBJECT_SELF,"BBCOUNT")+1;
 int nXP=GetJournalQuestExperience("j_beholdband");
 int nGold=(75*nCount)+d100();

 if (GetIsObjectValid(oBBA))
  {
   DestroyObject(oBBA);
   SetLocalInt(OBJECT_SELF,"BBCOUNT",nCount);
   GiveXPToCreature(oPC,nXP/3);
   GiveGoldToCreature(oPC,nGold);

   //if (nCount==3)
   //AddJournalQuestEntry("j_beholdband",5,oPC);
  }

 else if (GetIsObjectValid(oBBB))
  {
   DestroyObject(oBBB);
   SetLocalInt(OBJECT_SELF,"BBCOUNT",nCount);
   GiveXPToCreature(oPC,nXP/3);
   GiveGoldToCreature(oPC,nGold);

   //if (nCount==3)
    //AddJournalQuestEntry("j_beholdband",5,oPC);
  }

 else if (GetIsObjectValid(oBBC))
  {
   DestroyObject(oBBC);
   SetLocalInt(OBJECT_SELF,"BBCOUNT",nCount);
   GiveXPToCreature(oPC,nXP/3);
   GiveGoldToCreature(oPC,nGold);

   //if (nCount==3)
    //AddJournalQuestEntry("j_beholdband",5,oPC);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("Where is the piece?");
  }
}
