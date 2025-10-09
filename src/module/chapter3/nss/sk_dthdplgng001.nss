/*Modified version of nw_c2_default7
Handles Death of Doppelgangers in Bardic Performance Quest*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nCount=GetLocalInt(oMod,"PDPLGNG")+1;
 int nXP=GetJournalQuestExperience("j_perform");

 if (nCount==5)
  {
   AddJournalQuestEntry("j_perform",5,oPC);
   GiveXPToCreature(oPC,nXP/4);
  }

 SetLocalInt(oMod,"PDPLGNG",nCount);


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
