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

 int nAlign=GetAlignmentLawChaos(oPC);

 if (nDone==TRUE)
  return;

 if (nAlign==ALIGNMENT_LAWFUL)
  CreateItemOnObject("lawsickle005");

 else
  CreateItemOnObject("savagesickle005");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
