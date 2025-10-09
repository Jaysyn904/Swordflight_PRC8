void main()
{
 object oPC=GetPCSpeaker();
 object oQrzt=OBJECT_SELF;
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 effect eEffect=GetFirstEffect(oQrzt);
 object oKey=GetItemPossessedBy(oQrzt,"sewerkey002");
 int nXP=GetJournalQuestExperience("j_querzat");

 BlackScreen(oPC);

 while (GetIsEffectValid(eEffect))
  {
   if (GetEffectType(eEffect)==EFFECT_TYPE_POLYMORPH)
    {
     RemoveEffect(oQrzt,eEffect);
    }

   eEffect=GetNextEffect(oQrzt);
  }

 ActionGiveItem(oKey,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 SetName(OBJECT_SELF,"Querzat the Former Wererat");
 DelayCommand(1.6,FadeFromBlack(oPC));
 DelayCommand(1.8,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF)));
}
