//Imbue creature w/Fire Immunity if underwater
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eBoost=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
 int nUW=GetLocalInt(GetArea(OBJECT_SELF),"UNDERWATER");


 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nUW=TRUE)
    {
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBoost,OBJECT_SELF);
    }
  }
}
