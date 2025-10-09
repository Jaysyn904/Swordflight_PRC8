//Gives the creature concealment upon spawn
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nConceal=GetLocalInt(OBJECT_SELF,"CONCEALNUM");
 effect eConceal = EffectConcealment(nConceal, MISS_CHANCE_TYPE_NORMAL);
 eConceal = ExtraordinaryEffect(eConceal);


 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eConceal,OBJECT_SELF);
  }
}
