const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 int nRndA=Random(3)+1;
 int nRndB=Random(4)+1;
 int nRndC=Random(10)+1;
 effect eUvis=ExtraordinaryEffect(EffectUltravision());

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch(nRndA)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wswmgs012",OBJECT_SELF); //Greatsword +3
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wblmfh011",OBJECT_SELF); //Heavy Flail +3
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_waxmgr011",OBJECT_SELF); //Greataxe +3
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

   switch (nRndB)
    {
     case 1:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;

     case 2:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;

     case 3:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;

     case 4:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;
    }

   if (nRndC < 4)
    {
     SetLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT","sai_knockdown001");
    }

   else if (nRndC < 7)
    {
     SetLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT","sai_disarm001");
    }

   else
    {
     CreateItemOnObject("nw_it_msmlmisc13",OBJECT_SELF); //Skeleton Knuckle
    }

   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eUvis,OBJECT_SELF);
  }
}
