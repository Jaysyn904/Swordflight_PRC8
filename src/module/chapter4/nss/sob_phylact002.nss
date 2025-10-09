void main()
{
 location lSelf=GetLocation(OBJECT_SELF);

 ActionCastSpellAtLocation(SPELL_NEGATIVE_ENERGY_BURST,lSelf,METAMAGIC_NONE,TRUE,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
 SpeakString("Negative energy bursts from the phylactery when it is struck.");
}
