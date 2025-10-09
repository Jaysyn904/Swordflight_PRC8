void main()
{
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);
 location lSelf=GetLocation(OBJECT_SELF);
 object oAltar=GetObjectByTag("pl_doomaltar002");

 SignalEvent(oAltar,EventUserDefined(101));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
}
