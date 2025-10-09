void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eBoom=EffectVisualEffect(VFX_IMP_ACID_L);

 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eBoom,OBJECT_SELF));
 DelayCommand(2.0,ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lSelf,45.0));
 SpeakString("The barrels explode in a cloud of acidic gas.");
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_scorch001",lSelf);
 SetPlotFlag(OBJECT_SELF,FALSE);
 DelayCommand(2.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
