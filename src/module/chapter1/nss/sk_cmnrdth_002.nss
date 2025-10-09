/*Modified version of nw_c2_default7

  Special OnDeath event handler for NPCs involved in Haldin's Quest.
  Adjusts killer's alignment and gives PC appropriate messages.
  Also sends signal to generate guard to stop PC if too many NPCs are killed.
*/

void main()
{
 object oPC = GetLastKiller();
 object oArea=GetObjectByTag("ShiftingSands003");
 int nZat=GetLocalInt(GetModule(),"ZATBOOK");
 int ndeaths=GetLocalInt(GetArea(OBJECT_SELF),"DEATHS")+1;
 SetLocalInt(oArea,"DEATHS",ndeaths);
 SignalEvent(oArea,EventUserDefined(100));
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   //The master is responsible for the actions of his associates.
   oPC=GetMaster(oPC);
  }

 if (nZat==1)
  {
   if(GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
    {
     effect eCurse=ExtraordinaryEffect(EffectCurse());

     AddJournalQuestEntry("j_zatbook",2,oPC);
     AdjustAlignment(oPC, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You have killed the wrong person.",oPC);
     DelayCommand(1.0,FloatingTextStringOnCreature("Perhaps in the future you should be more careful.",oPC));
     DelayCommand(2.0,FloatingTextStringOnCreature("Wracked with guilt, you will be unable to function at peak efficiency for a while.",oPC));
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCurse,oPC,4320.0);
    }

    else if(GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)!= ALIGNMENT_GOOD)
    {
     AddJournalQuestEntry("j_zatbook",2,oPC);
     AdjustAlignment(oPC, ALIGNMENT_EVIL, 1);
     FloatingTextStringOnCreature("You have killed the wrong person.",oPC);
     DelayCommand(1.0,FloatingTextStringOnCreature("Perhaps in the future you should be more careful.",oPC));
     DelayCommand(2.0,FloatingTextStringOnCreature("The authorities may not be able to overlook too many murders.",oPC));
    }

     SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);
     SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
   }

 else
  {
   ExecuteScript("sk_cmnrdth_001",OBJECT_SELF);
  }
  ExecuteScript("prc_npc_death", OBJECT_SELF);
}
