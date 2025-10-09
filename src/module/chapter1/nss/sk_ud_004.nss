//UserDefined Script for the Hooded Mage.
#include "nw_i0_generic"

void main()
{
    int nUser = GetUserDefinedEventNumber();

    if(nUser == EVENT_PERCEIVE) // PERCEIVE
    {
     object oPC=GetLastPerceived();

     if (GetIsPC(oPC) && !GetIsEnemy(oPC) && !IsInConversation(OBJECT_SELF))
      {
       ClearAllActions(TRUE);
       AssignCommand(oPC,ClearAllActions(TRUE));
       ActionMoveToObject(oPC,TRUE);
       ActionStartConversation(oPC);
      }

     /*else if (GetIsPC(oPC) && GetIsEnemy(oPC))
     {
      SpeakString("You have taken Tome of Zataroth! I must have it!");
     }*/
    }
}
