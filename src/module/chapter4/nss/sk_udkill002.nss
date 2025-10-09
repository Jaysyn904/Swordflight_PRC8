//Corpse remains visible & selectable after death
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eDeath=SupernaturalEffect(EffectDeath());

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   SetIsDestroyable(FALSE,FALSE,TRUE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,OBJECT_SELF);
  }
}
