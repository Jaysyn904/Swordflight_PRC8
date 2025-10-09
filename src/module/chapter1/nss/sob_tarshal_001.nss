#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nXP=GetJournalQuestExperience("j_sewer2");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 int nTrap=GetLocalInt(GetArea(OBJECT_SELF),"TRAPDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==FALSE)
  {
   AddJournalQuestEntry("j_sewer2",2,oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (nTrap==FALSE)
    {
     GiveXPToCreature(oPC,2*nXP);
    }

   else
    {
     GiveXPToCreature(oPC,nXP);
    }
  }
}
