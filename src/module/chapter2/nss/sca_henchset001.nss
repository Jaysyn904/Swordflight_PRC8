#include "prc_inc_util"

void main()
{
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"SPELLSET");

 if (nDone==FALSE)
  {
   PRCForceRest(oSelf);
   SetLocalInt(oSelf,"SPELLSET",TRUE);
  }
}
