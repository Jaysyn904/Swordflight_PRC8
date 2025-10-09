#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");
 object oTower=GetObjectByTag("pl_utiltower004");


 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 DelayCommand(5.0,ExecuteScript("s_fire001",oSelf));

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_LAVA,fSet);
   SignalEvent(oTower,EventUserDefined(100));
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
