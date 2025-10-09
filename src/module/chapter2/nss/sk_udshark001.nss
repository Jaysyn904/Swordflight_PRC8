const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nUW=GetLocalInt(GetArea(OBJECT_SELF),"UNDERWATER");
 effect eFireimm=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nUW==TRUE)
    {
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFireimm,OBJECT_SELF);
    }
  }
}
