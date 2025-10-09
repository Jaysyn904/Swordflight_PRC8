/*Modified version of nw_c2_default7

  Default OnDeath event handler for NPCs.

  Adjusts killer's alignment if appropriate and
  alerts allies to our death.

  This version avoids updating the "Murder" variable,
  and is useful in large fights against good foes to reduce constant alignment adjustments.
  */

#include "x0_i0_henchman"
#include "x2_inc_compon"
//#include "x0_i0_spawncond"

void main()
{
    object oKiller = GetLastKiller();
    int nAsc=GetAssociateType(oKiller);
    object oArea=(GetArea(OBJECT_SELF));
    int nCount=GetLocalInt(oArea,"KILLCOUNT")+1;
    int nLimit=GetLocalInt(oArea,"DEATHLIMIT");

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

    /*
    int nMurder=GetLocalInt(GetModule(),"MURDER");
    if (GetIsPC(oKiller))
     {
      SetLocalInt(GetModule(),"MURDER",nMurder+1);
     }*/

  if (nCount==nLimit && GetIsPC(oKiller))
   {
    if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 6);
     FloatingTextStringOnCreature("You have killed many champions of good.",oKiller);
    }

    else if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 4);
     FloatingTextStringOnCreature("You have killed many champions of good.",oKiller);
    }

    else if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You have killed many champions of good.",oKiller);
    }

    GiveXPToCreature(oKiller,nLimit);
    SetLocalInt(oArea,"KILLCOUNT",0);
   }

   else
    SetLocalInt(oArea,"KILLCOUNT",nCount);

   if (!GetIsPC(oKiller) && GetAssociateType(OBJECT_SELF)==ASSOCIATE_TYPE_DOMINATED && GetIsPC(GetMaster(OBJECT_SELF)))
    {
     AdjustAlignment(GetMaster(OBJECT_SELF),ALIGNMENT_EVIL,1+d2());
     FloatingTextStringOnCreature("You have led an innocent to his death.",GetMaster(OBJECT_SELF));
    }

   /*if (GetIsPC(oKiller) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel)
       && GetLocalInt(oKel,"HENCHBREAK") < 1)
    {
     SetLocalInt(oKel,"HENCHBREAK",1);
    }*/

    if (GetStringLeft(GetTag(OBJECT_SELF),4)=="deva")
     {
      SendMessageToPC(oKiller,"You have defeated a mighty Deva.");
      GiveXPToCreature(oKiller,75);
     }

    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    /* NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    {
         SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    }*/
  //craft_drop_items(oKiller);
}
