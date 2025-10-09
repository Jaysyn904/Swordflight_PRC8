//Causes chest to transform into a mimic when opened
void main()
{
 object oPC=GetLastOpenedBy();
 //effect eFreeze=EffectParalyze();
 //effect eVis=EffectVisualEffect(VFX_IMP_SLOW);

 SignalEvent(OBJECT_SELF,EventUserDefined(100));
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFreeze,oPC,5.0);
 //ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 FloatingTextStringOnCreature("As you open what appears to be a chest, it reveals itself as a mimic and attacks!",oPC);
}
