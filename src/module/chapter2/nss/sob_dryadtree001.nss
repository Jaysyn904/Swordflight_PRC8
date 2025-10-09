void main()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oDryad=GetNearestObjectByTag("dryad"+sID);
 location lSelf=GetLocation(OBJECT_SELF);
 effect eKill=EffectDeath(TRUE);
 object oKiller=GetLastKiller();
 int nAsc=GetAssociateType(oKiller);
 int nQuest=GetLocalInt(GetModule(),"DRYADQUEST");
 int nCount=GetLocalInt(GetModule(),"DRYADKILL");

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

  if (nQuest > 1)
     {
      if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
       {
        AdjustAlignment(oKiller, ALIGNMENT_EVIL, 4);
        FloatingTextStringOnCreature("You have killed someone with questionable justification.",oKiller);
       }

      else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
       {
        AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
        FloatingTextStringOnCreature("You have killed someone with questionable justification.",oKiller);
       }

      else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
       {
        AdjustAlignment(oKiller, ALIGNMENT_EVIL, 1);
        FloatingTextStringOnCreature("You have killed someone with questionable justification.",oKiller);
       }
     }

  else
    {
     if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
      {
       AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
       FloatingTextStringOnCreature("You have killed someone with questionable justification.",oKiller);
      }

     else
      {
       AdjustAlignment(oKiller, ALIGNMENT_EVIL, 1);
       FloatingTextStringOnCreature("You have killed someone with questionable justification.",oKiller);
      }
     }

 SetLocalInt(GetModule(),"DRYADKILL",nCount+1);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oDryad);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treestump001",lSelf);

 SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);
 SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
}
