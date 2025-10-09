//Have creature spawn wounded.
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(50)+15;
 effect eDamage=EffectDamage(nRnd,DAMAGE_TYPE_SLASHING);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {

   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,OBJECT_SELF);
  }
}
