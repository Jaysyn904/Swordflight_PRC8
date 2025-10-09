#include "s_library001"

void main()
{
 object oEnter=GetEnteringObject();

 if (!GetIsPC(oEnter) && GetTag(oEnter)=="TavernDrunk"
     && GetLocalInt(oEnter,"DRUNKDONE")==FALSE)
  {
   Intoxicate(oEnter);
   SetLocalInt(oEnter,"DRUNKDONE",TRUE);
  }

 if (GetIsPC(oEnter) && GetLocalInt(OBJECT_SELF,"ONCEDONE") == FALSE)
  {
   AddJournalQuestEntry("j_opening",1,oEnter);
   //GiveGoldToCreature(oEnter,50);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
