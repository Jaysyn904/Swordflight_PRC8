const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND);
 effect eHP=ExtraordinaryEffect(EffectTemporaryHitpoints(200));
 effect eResA=ExtraordinaryEffect(EffectDamageResistance(DAMAGE_TYPE_MAGICAL,1));
 effect eAB=EffectAttackIncrease(d2()+2);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHP,OBJECT_SELF);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResA,OBJECT_SELF);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAB,OBJECT_SELF);
  }

}
