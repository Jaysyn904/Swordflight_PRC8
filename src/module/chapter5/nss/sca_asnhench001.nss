void main()
{
 object oSelf=OBJECT_SELF;
 //object oTarget=GetLocalObject(oSelf,"Henchman_Spell_Target");

 //ActionCastSpellAtObject(SPELLABILITY_AS_GHOSTLY_VISAGE,oTarget);
 //ActionUseFeat(FEAT_PRESTIGE_SPELL_GHOSTLY_VISAGE,oSelf);
 DecrementRemainingFeatUses(oSelf,FEAT_PRESTIGE_SPELL_GHOSTLY_VISAGE);
 ActionCastSpellAtObject(SPELL_GHOSTLY_VISAGE,oSelf,METAMAGIC_ANY,TRUE);
}
