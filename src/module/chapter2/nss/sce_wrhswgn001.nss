#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nCount=GetLocalInt(GetArea(oSelf),"SEARCHCOUNT");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_wgloves");

 if (nCount==9 && nJournal < 3)
  {
   AddJournalQuestEntry("j_wgloves",2,oPC);
   SendMessageToPC(oPC,"A thorough search of the wagons and your queries to the other workers have not turned up anything. It seems you are not going to find the gloves.");
  }

 if (GetObjectType(oSelf)==OBJECT_TYPE_CREATURE)
  {
    WalkWayPoints();
  }
}
