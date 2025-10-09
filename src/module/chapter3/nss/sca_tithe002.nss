void main()
{
 object oPC=GetPCSpeaker();
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nGold=GetGold(oPC);
 int nXP=GetJournalQuestExperience("j_tithe");
 int nQuest=GetLocalInt(GetModule(),"TITHEDONE");


 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("You do not have enought gold.");
  }

 else
  {
   TakeGoldFromCreature(nPrice,oPC,TRUE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);

   if (nQuest==2)
    GiveXPToCreature(oPC,nXP/2);

   else
    GiveXPToCreature(oPC,nXP);

   SetLocalInt(GetModule(),"TITHEDONE",3);
   AddJournalQuestEntry("j_tithe",3,oPC);

   effect eFail=GetFirstEffect(oPC);

   while(GetIsEffectValid(eFail))
    {
     if(GetEffectSubType(eFail)==SUBTYPE_SUPERNATURAL)
        {
         if(GetEffectType(eFail)==EFFECT_TYPE_SPELL_FAILURE)
          {
           RemoveEffect(oPC,eFail);
          }
        }

     eFail=GetNextEffect(oPC);
    }
   }
}
