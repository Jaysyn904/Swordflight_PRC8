//potionpack001
//when acquired, this gives the player random potions determined by his level.
//For reference:
//NW_IT_MPOTION001: Cure Light Wounds Potion
//NW_IT_MPOTION020: Cure Moderate Wounds
//NW_IT_MPOTION002: Cure Serious Wounds
//NW_IT_MPOTION003: Cure Critical Wounds
//NW_IT_MPOTION012: Heal
//NW_IT_MPOTION016: Aid
//NW_IT_MPOTION005: Barkskin
//NW_IT_MPOTION009: Bless
//X2_IT_MPOTION002: Death Armor
//NW_IT_MPOTION008: Invisibility
//NW_IT_MPOTION004: Speed
//NW_IT_MPOTION019: Lore
//NW_IT_MPOTION011: Lesser Restoration
//NW_IT_MPOTION006: Antidote

#include "x2_inc_switches"

void main()
{
    int nEvent=GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

//SendMessageToPC(GetFirstPC(),IntToString(nEvent));

    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
     oPC=GetModuleItemAcquiredBy();
     oItem=GetModuleItemAcquired();
     int nLevel=GetHitDice(oPC);
     int nRnda=Random(5)+1;
     int nRndb=Random(4)+1;
     int nRndc=Random(12)+1;
     string sHpot;
     string sOpot1;
     string sOpot2;
     string sVpot;
     int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

     if (!GetIsPC(oPC))
      return;

     FloatingTextStringOnCreature("You acquired some potions.",oPC,TRUE);

     /*if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
     }

     else
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
     }*/

     switch (nRnda)
      {
       case 1:
        sOpot1="NW_IT_MPOTION009"; //Bless
        break;
       case 2:
        sOpot1="NW_IT_MPOTION016"; //Aid
        break;
       case 3:
        sOpot1="NW_IT_MPOTION019"; //Lore
        break;
       case 4:
        sOpot1="NW_IT_MPOTION005"; //Barkskin
        break;
       case 5:
        sOpot1="X2_IT_MPOTION002"; //Death armor
        break;
      }

     switch (nRndb)
      {
       case 1:
        sVpot="NW_IT_MPOTION011"; //Lesser Restoration
        break;
       case 2:
        sVpot="NW_IT_MPOTION006 "; //Antidote
        break;
       case 3:
        sVpot="NW_IT_MPOTION008"; //Invisibility
        break;
       case 4:
        sVpot="hastepot001"; //Speed (NW_IT_MPOTION004)
        break;
      }

     if (nLevel <= 3)
      {
       sHpot="NW_IT_MPOTION001"; //Cure Light Wounds
       sOpot2=sOpot1;
      }
     else if (nLevel <= 7)
      {
       sHpot="NW_IT_MPOTION020"; //Cure Moderate Wounds
       sOpot2=sOpot1;
      }
     else if (nLevel <= 14)
      {
      sHpot="NW_IT_MPOTION002"; //Cure Serious Wounds
      sOpot2=sVpot;
      }
     else if (nLevel > 14)
      {
       sHpot="NW_IT_MPOTION003"; //Cure Critical Wounds
       sOpot2=sVpot;
      }

     switch (nRndc)
      {
       case 1:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot1,oPC,1);
       break;

       case 2:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot2,oPC,1);
       break;

       case 3:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot1,oPC,1);
       CreateItemOnObject(sOpot2,oPC,1);
       break;

       case 4:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot1,oPC,2);
       break;

       case 5:
       CreateItemOnObject(sHpot,oPC,2);
       CreateItemOnObject(sOpot1,oPC,1);
       break;

       case 6:
       CreateItemOnObject(sHpot,oPC,2);
       CreateItemOnObject(sOpot2,oPC,1);
       break;

       case 7:
       CreateItemOnObject(sHpot,oPC,2);
       CreateItemOnObject(sOpot1,oPC,1);
       CreateItemOnObject(sOpot2,oPC,1);
       break;

       case 8:
       CreateItemOnObject(sHpot,oPC,2);
       CreateItemOnObject(sOpot1,oPC,1);
       break;

       case 9:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot1,oPC,2);
       break;

       case 10:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot1,oPC,1);
       CreateItemOnObject(sOpot2,oPC,1);
       break;

       case 11:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot1,oPC,1);
       break;

       case 12:
       CreateItemOnObject(sHpot,oPC,1);
       CreateItemOnObject(sOpot2,oPC,1);
       break;
      }

     DestroyObject(oItem);
    }
}
