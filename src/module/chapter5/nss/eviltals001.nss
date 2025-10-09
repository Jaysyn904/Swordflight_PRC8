#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;
    //int nDone=GetLocalInt(OBJECT_SELF,"ETALDONE");

    //if (nDone==TRUE)
     //return;


    if (nEvent == X2_ITEM_EVENT_EQUIP)
    {
     oPC = GetPCItemLastEquippedBy();
     oItem = GetPCItemLastEquipped();

     int nAlign=GetGoodEvilValue(oPC);

     if (GetIsPC(oPC))
      {
       /*if (nAlign==0)
        {
         GiveXPToCreature(oPC,3);
         SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
         }*/

       AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
       FloatingTextStringOnCreature("Equipping this causes it to exert a corrupting influence. Your alignment has shifted towards evil.",oPC);
       //SetLocalInt(OBJECT_SELF,"ETALDONE",TRUE);
      }
    }
}
