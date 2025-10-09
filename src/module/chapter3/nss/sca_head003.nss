void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"pricehead003");
 int nXP=GetJournalQuestExperience("j_bounty");
 int nCount=GetLocalInt(OBJECT_SELF,"HEADCOUNT")+1;

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("Where's the head?");
  }

 else
  {
   DestroyObject(oHead);
   GiveGoldToCreature(oPC,1800);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"HEADCOUNT",nCount);

   if (nCount > 1)
    AddJournalQuestEntry("j_bounty",5,oPC);

   else
    AddJournalQuestEntry("j_bounty",4,oPC);
  }
}
