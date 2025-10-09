
//User-Defined Event for Ooze

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRndA=Random(10)+1;
 int nRndB=Random(7)+1;
 int nRndC=Random(4)+1;
 int nRndD=Random(3)+1;
 int nRndE=Random(18)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nMod=((nLevel/10)+d3());
 string sWine="alcwine00"+IntToString(nRndB);
 string sAle="alcale00"+IntToString(nRndC);
 string sLiq="alcliq00"+IntToString(nRndD);
 object oWeapon;
 object oPouch;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  switch(nRndC)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wswrp001",OBJECT_SELF); //Rapier
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wswls001",OBJECT_SELF); //Longsword
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_wblms001",OBJECT_SELF); //Morningstar
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 4:
     oWeapon=CreateItemOnObject("x2_it_wpwhip",OBJECT_SELF); //Whip
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nMod),oWeapon);

   switch (nRndB)
    {
     case 1:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 2:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 3:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 4:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 5:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 6:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;

     case 7:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;
    }


  if (nRndA > 4)
   {
    object oWine=CreateItemOnObject(sWine);
    SetDroppableFlag(oWine,TRUE);
   }

  if (nRndA > 5)
   {
    object oAle=CreateItemOnObject(sAle);
    object oLiq=CreateItemOnObject(sLiq);
    SetDroppableFlag(oAle,TRUE);
    SetDroppableFlag(oLiq,TRUE);
   }

  if (nRndA > 7)
   {
    switch (nRndE)
    {
     case 1:
     oPouch=CreateItemOnObject("goldpouch001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 2:
     oPouch=CreateItemOnObject("goldpouch002");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 3:
     oPouch=CreateItemOnObject("potionpack001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 4:
     oPouch=CreateItemOnObject("nw_it_medkit001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 5:
     oPouch=CreateItemOnObject("nw_it_medkit002");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 6:
     oPouch=CreateItemOnObject("nw_wblcl001"); //Club
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 7:
     oPouch=CreateItemOnObject("nw_wblmcl002"); //Club +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 8:
     oPouch=CreateItemOnObject("nw_wblmcl010"); //Club +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 9:
     oPouch=CreateItemOnObject("goldpouch003");
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 10:
     oPouch=CreateItemOnObject("nw_wspsc001"); //Sickle
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 11:
     oPouch=CreateItemOnObject("nw_wspmsc002"); //Sickle +1
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 12:
     oPouch=CreateItemOnObject("nw_wspmsc010"); //Sickle +2
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 13:
     oPouch=CreateItemOnObject("nw_it_mneck001"); //Amulet of Nat Armor +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 14:
     oPouch=CreateItemOnObject("nw_it_msmlmisc19"); //Fairy Dust
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 15:
     oPouch=CreateItemOnObject("nw_maarcl031"); //Nymph Cloak +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 16:
     oPouch=CreateItemOnObject("nw_maarcl092"); //Nymph Cloak +2
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 17:
     oPouch=CreateItemOnObject("nw_it_mboots001"); //Boots of Striding +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 18:
     oPouch=CreateItemOnObject("nw_it_mbracer012"); //Lesser Gauntlets of Ogre Power
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;
    }
   }
 }
}
