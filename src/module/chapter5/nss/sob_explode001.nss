void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog004","ss_acidfog005","****");
 effect eBoom=EffectVisualEffect(VFX_IMP_ACID_L);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sName=GetName(OBJECT_SELF);

 if (nDone==TRUE)
  return;

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBoom,OBJECT_SELF);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lSelf,45.0);
 SpeakString("A noxious cloud of gas bursts from the "+sName+"!");
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_scorch001",lSelf);
 DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
