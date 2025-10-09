#include "x2_inc_toollib"

void main()
{
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_CAVEFLOOR,1.0005);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
