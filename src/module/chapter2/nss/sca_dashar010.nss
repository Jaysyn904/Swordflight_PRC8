void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"sdrhead001");
 int nReward=GetJournalQuestExperience("j_wildquest");
 int nBounty=GetLocalInt(GetModule(),"BOUNTYHUNT")+1;

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("So where's the head?");
  }

 else
  {
   if (GetTag(OBJECT_SELF)=="dashar001")
    GiveGoldToCreature(oPC,1500);

   else
    GiveGoldToCreature(oPC,750);

   GiveXPToCreature(oPC,nReward/2);
   DestroyObject(oHead);

   if (nBounty==3)
    {
     SendMessageToPC(oPC,"You are gaining quite a reputation as a bounty hunter.");
     GiveXPToCreature(oPC,150);
    }

   SetLocalInt(GetModule(),"BOUNTYHUNT",nBounty);
  }
}
