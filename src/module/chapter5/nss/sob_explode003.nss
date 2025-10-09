void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eBoom=EffectVisualEffect(VFX_IMP_ACID_L);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBoom,OBJECT_SELF);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lSelf,45.0);
 SpeakString("A toxic cloud of acidic gas bursts from the barrels!");
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_scorch001",lSelf);
 DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
