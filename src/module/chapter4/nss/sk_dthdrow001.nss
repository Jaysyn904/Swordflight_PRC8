/*Modified version of nw_c2_default7
Handles Priestess of Lolth's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 int nCheck=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_holysymbolb");
 int nAdjust=2+d2();

 if (nCheck > 0)
  {
   FloatingTextStringOnCreature("You instigated violence with the drow after agreeing to work with them.",oPC);
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,nAdjust);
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
