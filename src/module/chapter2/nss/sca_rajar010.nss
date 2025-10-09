void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_thiefC");
 int nDeath=GetLocalInt(GetModule(),"TGMURDERB");
 object oItem=GetItemPossessedBy(oPC,"serkscarab001");
 object oRug=GetObjectByTag("serkcarpet002");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Hey! Where is it?");
   ActionPauseConversation();
  }

 else
  {
   if (nDeath==FALSE)
    {
     GiveGoldToCreature(oPC,3000);
     GiveXPToCreature(oPC,nXP);
    }

   if (GetIsObjectValid(oRug))
    DestroyObject(oRug);

   SetPlotFlag(oItem,FALSE);
   DestroyObject(oItem);
   SetLocalInt(GetModule(),"TGMURDERB",0);
  }
}
