// Slightly Modified version of x1_hen_identify
// Henchman tries to identify all items in his and the player's inventory,
// for a price.

void IdentifyAll(object oObject, object oMaster);

void main()
{
 object oPC = GetMaster(OBJECT_SELF);
 object oHenchB=GetObjectByTag("garad001");
 object oHenchC=GetObjectByTag("gund001");
 object oHenchD=GetObjectByTag("chelys001");
 object oHenchE=GetObjectByTag("korzob001");
 object oHenchF=GetObjectByTag("broadfoot002");

  if (GetGold(GetPCSpeaker()) >= 125)
  {
   TakeGoldFromCreature(125,GetPCSpeaker(),TRUE);
   IdentifyAll(oPC, oPC);
   IdentifyAll(OBJECT_SELF, oPC);

   if (GetAssociateType(oHenchB) == ASSOCIATE_TYPE_HENCHMAN)
    IdentifyAll(oHenchB,oPC);

   if (GetAssociateType(oHenchC) == ASSOCIATE_TYPE_HENCHMAN)
    IdentifyAll(oHenchC,oPC);

   if (GetAssociateType(oHenchD) == ASSOCIATE_TYPE_HENCHMAN)
    IdentifyAll(oHenchD,oPC);

   if (GetAssociateType(oHenchE) == ASSOCIATE_TYPE_HENCHMAN)
    IdentifyAll(oHenchE,oPC);

   if (GetAssociateType(oHenchF) == ASSOCIATE_TYPE_HENCHMAN)
    IdentifyAll(oHenchF,oPC);
  }

 else
  {
   ActionSpeakString("I'm sorry, but you don't have enough gold. Come back when you do.");
  }
}

void IdentifyAll(object oObject, object oPC)
{

    int nMyLore = GetSkillRank(SKILL_LORE, OBJECT_SELF); // henchman lore rank
    int nItemValue; // gold value of item
    string sMaxValue = Get2DAString("SkillVsItemCost", "DeviceCostMax", nMyLore); // max value that the henchman can id
    int nMaxValue = StringToInt(sMaxValue);

    // * Handle overflow (November 2003 - BK)
    if (sMaxValue == "")
    {
        nMaxValue = 120000000;
    }

    object oItem = GetFirstItemInInventory(oObject);
    while(oItem != OBJECT_INVALID)
    {
        if(!GetIdentified(oItem))
        {
            SetIdentified(oItem, TRUE); // setting TRUE to get the true value of the item
            nItemValue = GetGoldPieceValue(oItem);
            SetIdentified(oItem, FALSE); // back to FALSE
            if(nMaxValue >= nItemValue)
            {
                SetIdentified(oItem, TRUE);
                SendMessageToPC(oPC, GetName(OBJECT_SELF) + " " +  GetStringByStrRef(75930) + " " + GetName(oItem));
            }
        }
        oItem = GetNextItemInInventory(oObject);
    }
}

