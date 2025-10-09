void main()
{
 object oSelf=OBJECT_SELF;

 DecrementRemainingFeatUses(OBJECT_SELF,FEAT_SUMMON_UNDEAD);
 ActionCastSpellAtLocation(SPELLABILITY_BG_CREATEDEAD,GetLocation(oSelf));
 //ActionCastSpellAtLocation(SPELLABILITY_BG_CREATEDEAD,GetLocation(oSelf),METAMAGIC_ANY,TRUE);
 //ActionUseFeat(FEAT_SUMMON_UNDEAD,oTarget);
}
