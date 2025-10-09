//This function copied from the NWN Lexicon (found among the commentary on "GetItemACValue") - appears to be much the simplest way to address the problem of IDing Base Armor Type)
// Returns the base armor type as a number, of oItem
// -1 if invalid, or not armor, or just plain not found.
// 0 to 8 as the value of AC got from the armor - 0 for none, 8 for Full plate.
int GetArmorType(object oItem)
{
    // Make sure the item is valid and is an armor.
    if (!GetIsObjectValid(oItem))
        return -1;
    if (GetBaseItemType(oItem) != BASE_ITEM_ARMOR)
        return -1;

    // Get the identified flag for safe keeping.
    int bIdentified = GetIdentified(oItem);
    SetIdentified(oItem,FALSE);

    int nType = -1;
    switch (GetGoldPieceValue(oItem))
    {
        case    1: nType = 0; break; // None
        case    5: nType = 1; break; // Padded
        case   10: nType = 2; break; // Leather
        case   15: nType = 3; break; // Studded Leather / Hide
        case  100: nType = 4; break; // Chain Shirt / Scale Mail
        case  150: nType = 5; break; // Chainmail / Breastplate
        case  200: nType = 6; break; // Splint Mail / Banded Mail
        case  600: nType = 7; break; // Half-Plate
        case 1500: nType = 8; break; // Full Plate
    }
    // Restore the identified flag, and return armor type.
    SetIdentified(oItem,bIdentified);
    return nType;
}

void main()
{
 object oItem=GetInventoryDisturbItem();
 int nTypeA=GetBaseItemType(oItem);
 int nTypeB=GetInventoryDisturbType();
 int nArmor=GetArmorType(oItem);
 string sTag=GetTag(oItem);
 int nState=GetLocalInt(OBJECT_SELF,"PUZZLESTATE");
 string sSelf=GetTag(OBJECT_SELF);
 int nID=StringToInt(GetStringRight(sSelf,1));

 if (nID==1)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (nTypeA==BASE_ITEM_RAPIER)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_TOWERSHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==7)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (nTypeA==BASE_ITEM_RAPIER)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_TOWERSHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==7)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==2)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (nTypeA==BASE_ITEM_LIGHTMACE)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_SMALLSHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==5)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (nTypeA==BASE_ITEM_LIGHTMACE)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_SMALLSHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==5)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==3) //Start with "PUZZLESTATE" set to 1 on #3
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (nTypeA==BASE_ITEM_GREATSWORD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==6)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_SMALLSHIELD || nTypeA==BASE_ITEM_LARGESHIELD || nTypeA==BASE_ITEM_TOWERSHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (nTypeA==BASE_ITEM_GREATSWORD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==6)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_SMALLSHIELD || nTypeA==BASE_ITEM_LARGESHIELD || nTypeA==BASE_ITEM_TOWERSHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }
  }

 else if (nID==4)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (nTypeA==BASE_ITEM_BATTLEAXE)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_LARGESHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==4)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (nTypeA==BASE_ITEM_BATTLEAXE)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_LARGESHIELD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_ARMOR && nArmor==4)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 SetLocalInt(OBJECT_SELF,"SPEAKDONE",TRUE);
}
