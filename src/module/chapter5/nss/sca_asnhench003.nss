void main()
{
 object oSelf=OBJECT_SELF;
 object oTarget=GetLocalObject(oSelf,"Henchman_Spell_Target");

 //ActionUseFeat(FEAT_PRESTIGE_INVISIBILITY_2,oTarget);
 DecrementRemainingFeatUses(oSelf,FEAT_PRESTIGE_INVISIBILITY_2);
 ActionCastSpellAtObject(SPELL_IMPROVED_INVISIBILITY,oTarget,METAMAGIC_ANY,TRUE);
}
