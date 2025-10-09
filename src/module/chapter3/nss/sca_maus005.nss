void main()
{
 object oPC=GetPCSpeaker();
 object oRod=GetItemPossessedBy(oPC,"stlnclstrod001");
 int nXP=GetJournalQuestExperience("j_celestial");
 int nAlign=GetGoodEvilValue(oPC);

 if (!GetIsObjectValid(oRod))
  {
   ActionPauseConversation();
   SpeakString("Where is the rod?");
  }

 else
  {
   DestroyObject(oRod);
   GiveGoldToCreature(oPC,2000);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
   AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

   if (nAlign==0)
    {
     GiveXPToCreature(oPC,6);
     SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
    }
  }
}
