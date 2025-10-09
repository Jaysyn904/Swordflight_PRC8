void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_raythan");
 object oBag=GetItemPossessedBy(oPC,"debtbag001");
 object oRonan=GetObjectByTag("raythan001");

 if (!GetIsObjectValid(oBag))
  {
   ActionPauseConversation();
   SpeakString("Where is the gold?");
  }

 else
  {
   DestroyObject(oBag);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,3500);
   SetLocalInt(OBJECT_SELF,"PCTALK",5);

   if (GetIsObjectValid(oRonan) && !GetIsDead(oRonan) && GetLocalInt(oRonan,"PCTALK")==2)
    {
     DestroyObject(oRonan);
     CreateObject(OBJECT_TYPE_CREATURE,"raythan002",GetLocation(GetObjectByTag("wp_raythan002")));
    }
  }
}
