#include "prc_inc_util"

void main()
{
 object oPC=GetFirstPC();
 //object oJump=GetObjectByTag("wp_valkpt005");
 int nLevel=GetHitDice(oPC);
 object oZar=GetObjectByTag("zarala001");
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=16000;

 if (nLevel < 23)
  nXP=64000;

 else if (nLevel < 25)
  nXP=32000;

 else if (nLevel > 26)
  nXP=8000;

 int nReward=nXP/nLevel;


 if (GetItemPossessedBy(oPC,sItem)==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You do want to actually bring the book you went to so much trouble to acquire, don't you?");
  }

 else
  {
   //DoSinglePlayerAutoSave();
   //SetLocalFloat(GetModule(),"MAINQUEST",3.1);
   AddJournalQuestEntry("j_rndfarm",6,oPC);
   SendMessageToPC(oPC,"You have completed numerous quests in Tethyr culminating in acquiring a valuable tome that should gain entrance to Candlekeep.");
   GiveXPToCreature(oPC,nReward+d100());
   AddJournalQuestEntry("j_book",10,oPC);
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+16);
   PRCForceRest(oPC);
   PRCForceRest(GetObjectByTag("zarala001"));
   //AssignCommand(oPC,JumpToObject(oJump));
   SetLocalFloat(GetModule(),"MAINQUEST",3.2);
   DelayCommand(5.0,AssignCommand(oPC,SpeakString("You spend a couple of uneventful weeks traveling on the Sword of Valkur. As you approach your destination, a storm descends buffeting the ship. Captain Tefaram seems unconcerned, and has asked you to come on deck to discuss plans of attack against the pirate base.")));

   SetLocalString(GetModule(),"DESTINATIONX","wp_valkpt005");
   DelayCommand(0.1,ExecuteScript("s_transition002",OBJECT_SELF));
  }
}
