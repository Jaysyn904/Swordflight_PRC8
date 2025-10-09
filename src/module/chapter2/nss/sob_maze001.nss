void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetObjectByTag("dr_mazegate001");
 object oArea=GetArea(OBJECT_SELF);
 int nState=GetLocalInt(oArea,"PUZZLESTATE");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nReward=GetJournalQuestExperience("j_tguild");
 object oRajar=GetObjectByTag("rajar001");

 if (nState==0 && nID==3)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==1 && nID==1)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==2 && nID==4)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==3 && nID==2)
  {
   PlaySound("as_cv_brickscrp2");
   GiveXPToCreature(oPC,nReward);
   SpeakString("The door unlocks! Congratulations, you have successfully run the maze.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
   SetLocked(oDoor,FALSE);
   SetLocked(GetObjectByTag("dr_mazeenter003"),FALSE);
   SetLocked(GetObjectByTag("dr_mazeenter004"),FALSE);
   DelayCommand(1.5,PlaySound("gui_picklockopen"));
   DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SetLocalInt(GetObjectByTag("dr_sewerdoortg001"),"PCTALK",1);

   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild")==1)
    {
     AddJournalQuestEntry("j_tguild",2,oPC);
    }

   else if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rajar")>=6)
    {
     AddJournalQuestEntry("j_rajar",8,oPC);
     SetPlotFlag(oRajar,FALSE);
     SetImmortal(oRajar,FALSE);
     AdjustReputation(oPC,oRajar,-100);
    }
  }

 else if (nState==4)
  {
   SpeakString("The door has been opened. There is nothing more to do with these plates.");
  }

 else
  {
   PlaySound("as_cv_brickscrp2");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("This is not the correct plate. The puzzle has been reset now, and must be started from the beginning.");
   SetLocalInt(oArea,"PUZZLESTATE",0);
  }
}
