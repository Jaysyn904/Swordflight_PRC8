/*Modified version of nw_c2_default7
Handles Ilkuzeram's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nXP=GetJournalQuestExperience("j_arnsar");

 AddJournalQuestEntry("j_arnsar",2,oPC);
 GiveXPToCreature(oPC,nXP/2);

 if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
  {
   AdjustAlignment(oPC, ALIGNMENT_EVIL, 6);
   FloatingTextStringOnCreature("You have killed an innocent person.",oPC);
  }

 else if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_NEUTRAL)
  {
   AdjustAlignment(oPC, ALIGNMENT_EVIL, 4);
   FloatingTextStringOnCreature("You have killed an innocent person.",oPC);
  }

 else if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_EVIL)
  {
   AdjustAlignment(oPC, ALIGNMENT_EVIL, 2);
   FloatingTextStringOnCreature("You have killed an innocent person.",oPC);
  }

 // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    // NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    {
         SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    }
}
