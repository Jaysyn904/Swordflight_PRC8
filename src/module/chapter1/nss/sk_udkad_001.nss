//UserDefined Script for Kadath.
#include "nw_i0_generic"

void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_PERCEIVE) // PERCEIVE
    {
     object oPC=GetLastPerceived();

     if (GetIsPC(oPC) && !IsInConversation(OBJECT_SELF)
         && GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
      {
       ClearAllActions(TRUE);
       AssignCommand(oPC,ClearAllActions(TRUE));
       ActionMoveToObject(oPC,TRUE);
       ActionStartConversation(oPC);
      }
    }
}
