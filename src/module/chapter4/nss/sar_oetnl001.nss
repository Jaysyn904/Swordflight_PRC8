#include "s_library001"

void main()
{
 object oPC=GetEnteringObject();
 object oDoorA=GetObjectByTag("dr_abyss064");
 object oTower=GetObjectByTag("pl_utiltower001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 MakeIndestructible(oDoorA);
 SignalEvent(oTower,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
