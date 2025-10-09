#include "x0_i0_spawncond"

void main()
{
 object oKiller=GetLastKiller();
 int nJournal=GetLocalInt(GetFirstPC(),"NW_JOURNAL_ENTRYj_fey");
 int nXP=GetJournalQuestExperience("j_fey");
 int nAsc=GetAssociateType(oKiller);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oKiller=GetMaster(oKiller);
     }

     //Handles NPC killed by trap
    if (GetObjectType(oKiller) == OBJECT_TYPE_TRIGGER)
     {
      if (GetIsObjectValid(GetTrapCreator(oKiller)))
       {
        oKiller=GetTrapCreator(oKiller);
       }
     }

 SetLocalInt(GetModule(),"DAINALA",1);

 if (nJournal==4 || nJournal==6)
    AddJournalQuestEntry("j_fey",8,GetFirstPC());

 if (GetIsPC(oKiller))
  {

   GiveXPToCreature(oKiller,nXP/2);

   if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 6);
     FloatingTextStringOnCreature("You have killed a champion of good.",oKiller);
    }

    else if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 4);
     FloatingTextStringOnCreature("You have killed a champion of good.",oKiller);
    }

    else if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You have killed a champion of good.",oKiller);
   }

   else if (GetAssociateType(OBJECT_SELF)==ASSOCIATE_TYPE_DOMINATED && GetIsPC(GetMaster(OBJECT_SELF)))
    {
     AdjustAlignment(GetMaster(OBJECT_SELF),ALIGNMENT_EVIL,1+d2());
     FloatingTextStringOnCreature("You have led an innocent to her death.",GetMaster(OBJECT_SELF));
     GiveXPToCreature(GetMaster(OBJECT_SELF),nXP/2);
    }
  }

    //Call to allies to let them know we're dead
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
