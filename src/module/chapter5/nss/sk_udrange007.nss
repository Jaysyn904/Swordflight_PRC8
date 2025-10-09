//Supply and equip different types of throwing weapons, based on PC's feats
//For Reference: tboldshrkn005, tbolddart005, tboldaxe005
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 object oItem;
 int nRnd=Random(3)+1;
 int nStackA=Random(9)+42;
 int nStackB=Random(20)+25;
 string sID=GetTag(OBJECT_SELF);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (d2()==2)
    {
     if (sID=="grig001" || sID=="pixie001")
      CreateItemOnObject("nw_it_msmlmisc19",OBJECT_SELF);
    }

   if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
    {
     oItem=CreateItemOnObject("tbolddart005",OBJECT_SELF,nStackA); //Thunderbolt Darts +5
     ActionEquipItem(oItem,INVENTORY_SLOT_RIGHTHAND);
     //SetDroppableFlag(oItem,FALSE);
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
    {
     oItem=CreateItemOnObject("tboldaxe005",OBJECT_SELF,nStackA); //Thunderbolt Axe +5
     ActionEquipItem(oItem,INVENTORY_SLOT_RIGHTHAND);
     //SetDroppableFlag(oItem,FALSE);
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
    {
     oItem=CreateItemOnObject("tboldshrkn005",OBJECT_SELF,nStackA); //Thunderbolt Shuriken +5
     ActionEquipItem(oItem,INVENTORY_SLOT_RIGHTHAND);
     //SetDroppableFlag(oItem,FALSE);
    }

   else
    {
     switch (nRnd)
      {
       case 1:
       oItem=CreateItemOnObject("tbolddart005",OBJECT_SELF,nStackB); //Thunderbolt Darts +5
       ActionEquipItem(oItem,INVENTORY_SLOT_RIGHTHAND);
       //SetDroppableFlag(oItem,FALSE);
       break;

       case 2:
       oItem=CreateItemOnObject("tboldaxe005",OBJECT_SELF,nStackB); //Thunderbolt Axe +5
       ActionEquipItem(oItem,INVENTORY_SLOT_RIGHTHAND);
       //SetDroppableFlag(oItem,FALSE);
       break;

       case 3:
       oItem=CreateItemOnObject("tboldshrkn005",OBJECT_SELF,nStackB); //Thunderbolt Shuriken +5
       ActionEquipItem(oItem,INVENTORY_SLOT_RIGHTHAND);
       //SetDroppableFlag(oItem,FALSE);
       break;
      }
    }
  }
}
