/*Modified version of nw_c2_default7
Handles Mage Assassin's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nCount=GetLocalInt(oMod,"ZEKASN")+1;
 int nXP=GetJournalQuestExperience("j_asn");

 if (nCount==1)
  {
   AddJournalQuestEntry("j_asn",1,oPC);
  }

 GiveXPToCreature(oPC,nXP/nCount);
 SetLocalInt(oMod,"ZEKASN",nCount);
 AddJournalQuestEntry("j_asnrat",3,oPC);
 GiveXPToCreature(oPC,GetJournalQuestExperience("j_asnrat"));
 DestroyObject(GetObjectByTag("sparkblue103"));
 DestroyObject(GetObjectByTag("sparkblue104"));
 SetLocked(GetObjectByTag("dr_home027"),FALSE);
 SetLocked(GetObjectByTag("dr_home028"),FALSE);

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
