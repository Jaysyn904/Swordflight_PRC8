void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 int nGold=GetGold(oPC);
 object oGem=GetItemPossessedBy(oPC,"NW_IT_GEM005");
 int nStack=GetItemStackSize(oGem);
 object oLute=GetItemPossessedBy(oZar,"zarlute001");
 effect eHit=EffectVisualEffect(VFX_COM_HIT_ELECTRICAL);
 int nXP=GetJournalQuestExperience("j_lute");

 if (!GetIsObjectValid(oGem) || !GetIsObjectValid(oLute) || nGold < 750)
  {
   SpeakString("Something seems to be missing.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oLute);
   TakeGoldFromCreature(750,oPC,TRUE);

   if (nStack > 1)
    SetItemStackSize(oGem,nStack-1);

   else
    DestroyObject(oGem);

   ActionPauseConversation();
   ActionPlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,4.0);
   DelayCommand(4.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,OBJECT_SELF));
   ActionResumeConversation();
   CreateItemOnObject("zarlute002",oZar);
   GiveXPToCreature(oPC,nXP);
  }
}
