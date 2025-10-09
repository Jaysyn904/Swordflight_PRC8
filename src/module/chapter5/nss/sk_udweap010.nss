const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 int nRndA=Random(3)+1;
 int nRndB=Random(5)+1;
 int nRndC=Random(7)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nMod=((nLevel/10)+d2());
 object oPouch;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch(nRndA)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wplsc001",OBJECT_SELF); //Scythe
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wblfh001",OBJECT_SELF); //Heavy Flail
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_wplss001",OBJECT_SELF); //Spear
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

  if (nRndB > 3)
   {
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nMod),oWeapon);
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(nMod),oWeapon);

    object oKnuckle=CreateItemOnObject("nw_it_msmlmisc13");
    SetDroppableFlag(oKnuckle,TRUE);

    switch (nRndC)
    {
     case 1:
     oPouch=CreateItemOnObject("nw_it_mring021"); //Copper ring
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 2:
     oPouch=CreateItemOnObject("nw_wswdg001"); //Dagger
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 3:
     oPouch=CreateItemOnObject("nw_wblmml002"); //Mace +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 4:
     oPouch=CreateItemOnObject("nw_waxhn001"); //Handaxe
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 5:
     oPouch=CreateItemOnObject("nw_it_mneck001"); //Amulet of Nat Armor +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 6:
     oPouch=CreateItemOnObject("nw_it_mbracer002"); //Bracers +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 7:
     oPouch=CreateItemOnObject("nw_it_mring022"); //Silver ring
     SetDroppableFlag(oPouch,TRUE);
     break;
    }
   }
  }
}
