//Create strength-enhancing item.
//Minor differences in the specific item created possible due to class.

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oItem;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nSpc=GetLevelByClass(CLASS_TYPE_CLERIC,oPC)+GetLevelByClass(CLASS_TYPE_PALADIN,oPC);


 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==FALSE)
  {
   if (nSpc >= 1)
    {
     oItem=CreateItemOnObject("mightwand001",OBJECT_SELF);
    }

   else
    {
     CreateItemOnObject("bullbelt001",OBJECT_SELF);
    }


   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
