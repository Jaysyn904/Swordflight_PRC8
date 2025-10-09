const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 int nRndA=Random(3)+1;
 int nRndB=Random(10)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch(nRndA)
    {
     case 1:
     oWeapon=CreateItemOnObject("giantweapon001",OBJECT_SELF); //Greatsword
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("giantweapon002",OBJECT_SELF); //Heavy Flail
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("giantweapon003",OBJECT_SELF); //Halberd
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

   if (nRndB < 5)
    {
     SetLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT","sai_knockdown001");
    }
  }
}
