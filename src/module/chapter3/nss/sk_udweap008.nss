//Imbue equipped weapon with random type of elemental damage & Random Enhancement
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND);
 int nLevel=GetHitDice(OBJECT_SELF);
 int nRndA=Random(20)+1;
 int nRndB=Random(1)+2;
 int nRndC=Random(4)+1;
 int nRndD=Random(1)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nRndA < nLevel)
    {
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nRndB),oItem);

     switch (nRndC)
      {
       case 1:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d4),oItem);
       break;

       case 2:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d4),oItem);
       break;

       case 3:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d4),oItem);
       break;

       case 4:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),oItem);
       break;
      }
    }

   else
    {
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nRndD),oItem);

     switch (nRndC)
      {
       case 1:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1),oItem);
       break;

       case 2:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1),oItem);
       break;

       case 3:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1),oItem);
       break;

       case 4:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1),oItem);
       break;
      }
    }
  }
}
