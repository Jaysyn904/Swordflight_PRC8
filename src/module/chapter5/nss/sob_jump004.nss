#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 object oArea=GetArea(OBJECT_SELF);
 int nDead=GetLocalInt(OBJECT_SELF,"GOLEMDEAD");
 int nActive=GetLocalInt(oArea,"GOLEMOFF");

 if (nActive==FALSE && nDead==TRUE)
  SpeakString("A field of magical force prevents you from going forward. There is no apparent way to deactivate or get past it.");

 else
  FullJump(oPC,lDest);
}
