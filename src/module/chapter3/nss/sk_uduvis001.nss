//Gives the creature permanent Ultravision
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eUvis=ExtraordinaryEffect(EffectUltravision());
 //effect eConceal=EffectConcealment(25);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eUvis,OBJECT_SELF);
  }
}
