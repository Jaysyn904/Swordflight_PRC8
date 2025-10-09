//Zapped by lightning

#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);

 if (GetLocked(oDoor)==TRUE)
  {
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocked(oDoor,FALSE);
   DelayCommand(0.1,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
   SpeakString("The lever unlocks and opens the nearby door.");
  }

 else
  {
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SpeakString("The lever closes and locks the nearby door.");
  }


 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
