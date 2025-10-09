#include "s_library001"
#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_LAVA,1.1);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
