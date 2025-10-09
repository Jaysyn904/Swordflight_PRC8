//Makes the creature invisible upon spawn
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eInvis=EffectInvisibility(INVISIBILITY_TYPE_NORMAL);
 effect eVis = EffectVisualEffect(VFX_DUR_INVISIBILITY);
 effect eDur = EffectVisualEffect(VFX_DUR_CESSATE_POSITIVE);
 effect eCover = EffectConcealment(50);
 effect eLink = EffectLinkEffects(eDur, eCover);
 eLink = EffectLinkEffects(eLink, eVis);


 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eInvis,OBJECT_SELF);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eLink,OBJECT_SELF);
  }
}
