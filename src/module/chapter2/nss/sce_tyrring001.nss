#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oRing;
 string sTag=GetTag(oSelf);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrring");

 if (sTag=="ferazha001")
  {
   oRing=GetItemPossessedBy(oSelf,"tyrring002");
  }

 else
  {
   oRing=GetItemPossessedBy(oSelf,"tyrring001");
  }

 if (nJournal==9 || nJournal==10)
  {
   IPRemoveAllItemProperties(oRing,DURATION_TYPE_PERMANENT);
  }
}
