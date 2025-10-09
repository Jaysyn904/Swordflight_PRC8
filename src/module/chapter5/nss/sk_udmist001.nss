//Make a creature appear as a cloud of mist
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
//effect eUvis=ExtraordinaryEffect(EffectUltravision());
 effect eVis = EffectVisualEffect(VFX_DUR_GHOST_SMOKE);
 effect eConceal=EffectConcealment(25);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eVis,OBJECT_SELF);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eConceal,OBJECT_SELF);
  }
}
