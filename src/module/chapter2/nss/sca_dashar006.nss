void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"leaderhead001");
 int nReward=GetJournalQuestExperience("j_dthshdw");
 int nBounty=GetLocalInt(GetModule(),"BOUNTYHUNT")+1;

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("So where's the head?");
  }

 else
  {
   if (GetTag(OBJECT_SELF)=="dashar001")
    GiveGoldToCreature(oPC,1000);

   else
    GiveGoldToCreature(oPC,500);

   GiveXPToCreature(oPC,nReward/3);
   DestroyObject(oHead);

    if (nBounty==3)
    {
     SendMessageToPC(oPC,"You are gaining quite a reputation as a bounty hunter.");
     GiveXPToCreature(oPC,150);
    }

   SetLocalInt(GetModule(),"BOUNTYHUNT",nBounty);
  }
}
