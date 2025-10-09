//Kill, but leave raiseable
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eDeath=EffectDeath();

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   SetIsDestroyable(FALSE,TRUE,TRUE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,OBJECT_SELF);
  }
}
