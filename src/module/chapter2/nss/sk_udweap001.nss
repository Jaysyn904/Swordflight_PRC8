//Randomly supply and equip different types of weapons
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
//For reference:
//Battleaxe=NW_WAXBT001
//Spear=NW_WPLSS001
//Mace=NW_WBLML001
//Small Shield=NW_ASHSW001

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
     oItemA=CreateItemOnObject("nw_waxbt001",OBJECT_SELF); //Battleaxe
     oItemB=CreateItemOnObject("nw_ashsw001",OBJECT_SELF); //Small Shield
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     ActionEquipItem(oItemB,INVENTORY_SLOT_LEFTHAND);
     SetDroppableFlag(oItemA,FALSE);
     SetDroppableFlag(oItemB,FALSE);
     break;

     case 2:
     oItemA=CreateItemOnObject("nw_wblml001",OBJECT_SELF); //Mace
     oItemB=CreateItemOnObject("nw_wblml001",OBJECT_SELF); //Mace
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     ActionEquipItem(oItemB,INVENTORY_SLOT_LEFTHAND);
     SetDroppableFlag(oItemA,FALSE);
     SetDroppableFlag(oItemB,FALSE);
     break;

     case 3:
     oItemA=CreateItemOnObject("nw_wplss001",OBJECT_SELF); //Spear
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);
     break;
    }
  }
}
