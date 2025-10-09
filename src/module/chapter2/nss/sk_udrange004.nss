//Randomly supply and equip different types of ranged weapons
//Suitable for medium to large creatures
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
//For reference:
//NW_WBWMLN008=Longbow +2
//NW_WBWMXH008=Heavy Crossbow +2
//NW_WBWMSL009=Sling+2
//NW_WAMMAR003=Acid Arrows
//acidbolt001=Acid Bolts
//NW_WAMMBU003=Farel's Gold (Bullet)


void main()
{
 int nUser = GetUserDefinedEventNumber();
 //object oPC=GetFirstPC();
 object oItemA;
 object oItemB;
 int nRnd=Random(3)+1;
 int nStack=Random(33)+1;
 //int nLevel=GetHitDice(OBJECT_SELF);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch (nRnd)
    {
     case 1:
     oItemA=CreateItemOnObject("nw_wbwmxh008",OBJECT_SELF); //Heavy Crossbow +2
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     oItemB=CreateItemOnObject("acidbolt001",OBJECT_SELF,nStack); //Acid Bolts
     SetIdentified(oItemB,FALSE);
     break;

     case 2:
     oItemA=CreateItemOnObject("nw_wbwmln008",OBJECT_SELF); //Longbow +2
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     oItemB=CreateItemOnObject("nw_wammar003",OBJECT_SELF,nStack); //Acid Arrows
     SetIdentified(oItemB,FALSE);
     break;

     case 3:
     oItemA=CreateItemOnObject("nw_wbwmsl009",OBJECT_SELF); //Sling +2
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     oItemB=CreateItemOnObject("nw_wammbu003",OBJECT_SELF,nStack); //Farel's Gold
     SetIdentified(oItemB,FALSE);
     break;
    }
  }
}
