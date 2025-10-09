//Modified version of nw_c2_default7
//Reward PC for bringing about Golem's death, even if he doesn't kill him himself.

#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
    object oPC=GetFirstPC();
    object oKiller = GetLastKiller();
    int nAsc=GetAssociateType(oKiller);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oKiller=GetMaster(oKiller);
     }

    if(!GetIsPC(oKiller))
    {
     FloatingTextStringOnCreature("The golem has been brought down.",oPC);
     GiveXPToCreature(oPC,200);
    }

    if (GetTag(oKiller)=="ruinfireelem001")
     {
      SetLocalInt(oKiller,"GOLKILL",TRUE);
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
  craft_drop_items(oKiller);
}
