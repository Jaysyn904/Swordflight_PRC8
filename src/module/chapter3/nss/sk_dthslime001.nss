//OnDeath event for slimes: splits into smaller slimes
#include "x0_i0_spawncond"
void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eSlime=EffectVisualEffect(VFX_COM_CHUNK_GREEN_MEDIUM);
 string sSlime="slime001";

 if (nID==3)
  sSlime="slime002";

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSlime,lSelf);
 CreateObject(OBJECT_TYPE_CREATURE,sSlime,lSelf,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,sSlime,lSelf,TRUE);
 SpeakString("You land what at first seems to be a killing blow, but it only splits the slime into two separate pieces, both of which continue to attack!");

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
