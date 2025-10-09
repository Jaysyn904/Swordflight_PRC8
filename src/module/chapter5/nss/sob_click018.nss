#include "x0_i0_henchman"

void main()
{
 object oPC=GetClickingObject();
 object oStone=GetItemPossessedBy(oPC,"roguestone001");
 object oKey=GetItemPossessedBy(oPC,"beholdkey001");
 object oZar=GetObjectByTag("zarala001");
 object oDoor=GetObjectByTag("dr_behold003");

 if (!GetIsObjectValid(oStone) && !GetIsObjectValid(oKey) && GetLocked(oDoor))
  {
   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(oPC,oZar) < 15.0)
    AssignCommand(oZar,SpeakString("We needed a rogue stone to get here, so I'm not sure we should enter that portal without one. We might not be able to get back from wherever it leads to."));

   else
    AssignCommand(oPC,SpeakString("We needed a rogue stone to get here, so I'm not sure we should enter that portal without one. We might not be able to get back from wherever it leads to."));
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
