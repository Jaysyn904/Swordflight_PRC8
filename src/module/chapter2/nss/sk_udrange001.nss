//Randomly supply and equip different types of ranged weapons
//Suitable for small, low-level creatures
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
//For reference:
//NW_WBWXL001=Light Crossbow
//NW_WBWMXL002=Light Crossbow +1
//NW_WBWXH001=Heavy Crossbow
//NW_WBWSH001=Shortbow
//NW_WBWMSH002=Shortbow +1
//NW_WBWSL001=Sling
//NW_WBWMSL001=Sling +1
//NW_WAMMAR002=Fire Arrows
//NW_WAMMBO002=Lightning Bolts
//NW_WAMMBU006=Ice Bullets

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
     oItemA=CreateItemOnObject("nw_wbwxl001",OBJECT_SELF); //Light Crossbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 8)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
      }

     oItemB=CreateItemOnObject("nw_wammbo002",OBJECT_SELF,nStack); //Lightning Bolts
     SetIdentified(oItemB,FALSE);
     break;

     case 2:
     oItemA=CreateItemOnObject("nw_wbwsh001",OBJECT_SELF); //Shortbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 8)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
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
      }

     oItemB=CreateItemOnObject("nw_wammbu006",OBJECT_SELF,nStack); //Ice Bullets
     SetIdentified(oItemB,FALSE);
     break;
    }
  }
}
