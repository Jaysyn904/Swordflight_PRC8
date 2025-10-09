#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;
    int nDone=GetLocalInt(OBJECT_SELF,"GTALDONE");

    if (nDone==TRUE)
     return;


    if (nEvent == X2_ITEM_EVENT_EQUIP)
    {
     oPC = GetPCItemLastEquippedBy();
     oItem = GetPCItemLastEquipped();

     int nAlign=GetGoodEvilValue(oPC);

     if (GetIsPC(oPC))
      {
       /*if (nAlign==100)
        {
         GiveXPToCreature(oPC,3);
         SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment.");
         }*/

       AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
       FloatingTextStringOnCreature("Equipping the Talisman seems to subtly alter your perceptions and inclinations, making you more ready to act virtuosly. Your alignment has shifted towards good.",oPC);
       SetLocalInt(OBJECT_SELF,"GTALDONE",TRUE);
      }
    }
}
