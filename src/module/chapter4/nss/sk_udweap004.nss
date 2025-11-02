//Random chance of placing Thunderbolt Throwing Axes in inventory
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 int nRnd=Random(10)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   /*if (nRnd==10)
    {
     oWeapon=CreateItemOnObject("tboldaxe003",OBJECT_SELF,50); //Thunderbolt Axe +3
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
    }

   else*/ if (nRnd > 6)
    {
     oWeapon=CreateItemOnObject("tboltaxe004",OBJECT_SELF,50); //Thunderbolt Axe +4
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
    }
  }
}
