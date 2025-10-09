const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;
 int nAC=d3();
 effect eTough=EffectTemporaryHitpoints(6+d6(2));
 effect eArmor=EffectACIncrease(nAC);
 object oSelf=OBJECT_SELF;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 5)
   {
    ApplyEffectToObject(DURATION_TYPE_PERMANENT,eTough,oSelf);
    ApplyEffectToObject(DURATION_TYPE_PERMANENT,eArmor,oSelf);
   }
 }
}
