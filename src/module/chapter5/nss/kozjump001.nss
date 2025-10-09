#include "x2_inc_switches"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent == X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();
   object oPort=GetObjectByTag("pl_portal012");
   location lReturn=GetLocation(oPC);
   object oJump=GetObjectByTag("wp_kozquest007");
   location lJump=GetLocation(oJump);
   string sArea=GetTag(GetArea(oPC));
   int nRest=GetLocalInt(GetModule(),"RESTYES");

   if (sArea=="ar_nashkel005" && nRest==TRUE)
    lReturn=GetLocation(GetObjectByTag("wp_innport001"));

   else if (sArea=="ar_candlekeep004" && nRest==TRUE)
    lReturn=GetLocation(GetObjectByTag("wp_innport002"));

   SetLocalLocation(oPort,"MYJUMP",lReturn);
   AssignCommand(oPC,JumpToLocation(lJump));
  }
}
