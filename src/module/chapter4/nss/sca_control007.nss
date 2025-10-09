void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_abyss003");
 object oDeva=GetObjectByTag("deva202");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_deva");
 int nXP=GetJournalQuestExperience("j_deva");
 effect eVisA=EffectVisualEffect(VFX_IMP_HARM);
 effect eVisB=EffectVisualEffect(VFX_IMP_KNOCK);
 effect eKill=SupernaturalEffect(EffectDeath());
 object oGund=GetObjectByTag("gund001");
 int nAsc=GetAssociateType(oGund);
 int nAlign=GetAlignmentGoodEvil(oPC);

 SetPlotFlag(oDeva,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDeva);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oDeva);
 GiveXPToCreature(oPC,nXP);
 SetLocked(oDoor,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDoor);
 DelayCommand(0.1,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(GetModule(),"TELUMAR",1);

 if (nQuest > 0)
  AddJournalQuestEntry("j_deva",5,oPC);

 if (nAlign==ALIGNMENT_GOOD)
  AdjustAlignment(oPC,ALIGNMENT_EVIL,7);

 else if (nAlign==ALIGNMENT_NEUTRAL)
  AdjustAlignment(oPC,ALIGNMENT_EVIL,5);

 else
  AdjustAlignment(oPC,ALIGNMENT_EVIL,3);

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oGund,SpeakString("You need to be careful. If you keep acting like this, I might mistake you for a goblin."));
  }
}
