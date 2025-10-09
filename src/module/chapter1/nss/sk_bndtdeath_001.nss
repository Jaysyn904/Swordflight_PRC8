//OnDeath script for Bandits
//Based on NW_C2_DEFAULT7

#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 int nBandit=GetLocalInt(GetModule(),"BANDITDEFEAT")+1;
 int nXP=GetJournalQuestExperience("j_guard");

 if (GetTag(OBJECT_SELF)=="bandit010" && nBandit >= 30)
  {
   AddJournalQuestEntry("j_guard",7,oPC);
   GiveXPToCreature(oPC,(nXP/2));
  }

 else if (GetTag(OBJECT_SELF)=="bandit010")
  {
   AddJournalQuestEntry("j_guard",6,oPC);
   GiveXPToCreature(oPC,(nXP/3));
  }

 SetLocalInt(GetModule(),"BANDITDEFEAT",nBandit);


    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
}
