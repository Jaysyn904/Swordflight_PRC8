//Makes the creature invisible upon spawn
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eInvis=EffectInvisibility(INVISIBILITY_TYPE_NORMAL);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eInvis,OBJECT_SELF);
  }
}
