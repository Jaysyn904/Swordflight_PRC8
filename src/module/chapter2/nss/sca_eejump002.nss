#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oJump=GetObjectByTag("wp_eejump"+sID);
 int nDone=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_eequest");
 //int nXP=GetJournalQuestExperience("j_eequest");

 FullJump(oPC,GetLocation(oJump));

 if (nDone < 2)
  {
   SetMapPinEnabled(GetObjectByTag("wp_eequest002"),1);
   AddJournalQuestEntry("j_eequest",2,oPC);
   SendMessageToPC(oPC,"You find yourself in another basement.");
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
