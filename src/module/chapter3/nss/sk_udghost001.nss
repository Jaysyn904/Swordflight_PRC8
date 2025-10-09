//User-Defined Event for Basilisk

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eGhost=EffectVisualEffect(VFX_DUR_ETHEREAL_VISAGE);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eGhost,OBJECT_SELF);
 }
}
