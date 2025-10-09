#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nDone==TRUE)
  return;

 if (nAlign==ALIGNMENT_EVIL)
  CreateItemOnObject("darkmoonrobe003");

 else if (nAlign==ALIGNMENT_GOOD)
  CreateItemOnObject("brokenrobe003");

 else
  CreateItemOnObject("balancerobe003");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
