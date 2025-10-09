//Randomly supply and equip different types of ranged weapons
//Suitable for medium to large creatures
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
//For reference:
//NW_WBWLN001=Longbow
//NW_WBWXH001=Heavy Crossbow
//NW_WBWSL001=Sling
//NW_WAMMAR002=Fire Arrows
//NW_WAMMBO005=Fire Bolt
//NW_WAMMBU005=Fire Bullet


void main()
{
 int nUser = GetUserDefinedEventNumber();
 //object oPC=GetFirstPC();
 object oItemA;
 object oItemB;
 int nRnd=Random(3)+1;
 int nStack=Random(33)+1;
 int nLevel=GetHitDice(OBJECT_SELF);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch (nRnd)
    {
     case 1:
     oItemA=CreateItemOnObject("nw_wbwxh001",OBJECT_SELF); //Heavy Crossbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 8)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(1),oItemA);
      }

     oItemB=CreateItemOnObject("nw_wammbo005",OBJECT_SELF,nStack); //Fire Bolts
     SetIdentified(oItemB,FALSE);
     break;

     case 2:
     oItemA=CreateItemOnObject("nw_wbwln001",OBJECT_SELF); //Longbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 8)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(1),oItemA);
      }

     oItemB=CreateItemOnObject("nw_wammar002",OBJECT_SELF,nStack); //Fire Arrows
     SetIdentified(oItemB,FALSE);
     break;

     case 3:
     oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 8)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(1),oItemA);
      }

     oItemB=CreateItemOnObject("nw_wammbu005",OBJECT_SELF,nStack); //Fire Bullet
     SetIdentified(oItemB,FALSE);
     break;
    }
  }
}
