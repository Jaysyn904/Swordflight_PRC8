void main()
{
 object oPC=GetEnteringObject();
 object oHran=GetObjectByTag("hrangarak001");
 float fDistance=GetDistanceBetween(oPC,oHran);
 object oDoorA=GetObjectByTag("dr_darkcult101");
 object oDoorB=GetObjectByTag("dr_darkcult102");
 object oDoorC=GetObjectByTag("dr_darkcult103");
 object oDoorD=GetObjectByTag("dr_darkcult104");
 object oDoorE=GetObjectByTag("dr_darkcult105");
 object oDoorF=GetObjectByTag("dr_darkcult106");
 object oDoorG=GetObjectByTag("dr_darkcult107");
 object oZombA=GetObjectByTag("zombie101");
 object oZombB=GetObjectByTag("zombie103");
 object oZombC=GetObjectByTag("zombie104");
 object oZombD=GetObjectByTag("zombie106");
 //object oZombE=GetObjectByTag("zombie102");
 //object oZombF=GetObjectByTag("zombie105");
 object oBoneA=GetObjectByTag("cultbones101");
 object oBoneB=GetObjectByTag("cultbones102");
 location lPC=GetLocation(oPC);
 effect eDestroy=EffectDeath(TRUE);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 //Puzzle Setup - might as well do it here
 object oSparkptA=GetObjectByTag("wp_gpspark101");
 object oSparkptB=GetObjectByTag("wp_gpspark102");
 object oSparkptC=GetObjectByTag("wp_gpspark103");
 object oSparkptD=GetObjectByTag("wp_gpspark104");
 object oSparkptE=GetObjectByTag("wp_gpspark105");
 object oSparkptF=GetObjectByTag("wp_gpspark106");
 object oSparkptG=GetObjectByTag("wp_gpspark107");
 object oSparkptH=GetObjectByTag("wp_gpspark108");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   if (fDistance > 15.0)
    {
     AssignCommand(oHran,JumpToObject(oPC));
    }

   AssignCommand(oDoorG,ActionCloseDoor(oDoorG));
   SetLocked(oDoorG,TRUE);
   SetLocalInt(oDoorG,"SPEAK",1);
   SetPlotFlag(oDoorA,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoorA);
   SetPlotFlag(oDoorB,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoorB);
   SetPlotFlag(oDoorC,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoorC);
   SetPlotFlag(oDoorD,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoorD);
   SetPlotFlag(oDoorE,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoorE);
   SetPlotFlag(oDoorF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDestroy,oDoorF);
   SignalEvent(oBoneA,EventUserDefined(100));
   SignalEvent(oBoneB,EventUserDefined(100));
   DelayCommand(0.1,AssignCommand(oZombA,ActionMoveToLocation(lPC)));
   DelayCommand(0.1,AssignCommand(oZombB,ActionMoveToLocation(lPC)));
   DelayCommand(0.1,AssignCommand(oZombC,ActionMoveToLocation(lPC)));
   DelayCommand(0.1,AssignCommand(oZombD,ActionMoveToLocation(lPC)));

   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptA));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptB));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptC));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptD));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptE));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptF));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptG));
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_sparkred001",GetLocation(oSparkptH));

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
