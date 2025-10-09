#include "x2_inc_cutscenep"

int CUTN=1; //3

void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");
 object oGnollA=GetObjectByTag("gnoll101");
 object oGnollB=GetObjectByTag("gnoll102");
 object oDemonA=GetObjectByTag("gnolldemon101");
 object oDemonB=GetObjectByTag("gnolldemon102");
 object oDemonC=GetObjectByTag("gnolldemon103");
 object oDemonD=GetObjectByTag("gnolldemon104");
 object oCutA=GetObjectByTag("wp_gnolldemon101");
 object oCutB=GetObjectByTag("wp_gnolldemon102");
 object oCutC=GetObjectByTag("wp_gnolldemon103");
 object oCutD=GetObjectByTag("wp_gnolldemon104");
 location lCutE=GetLocation(GetObjectByTag("wp_cutgnoll001"));
 location lCutF=GetLocation(GetObjectByTag("wp_yngo002"));
 object oRockA=GetObjectByTag("pl_cutbldr101");
 object oRockB=GetObjectByTag("pl_cutbldr102");
 object oRockC=GetObjectByTag("pl_cutbldr103");
 object oRockD=GetObjectByTag("pl_cutbldr104");
 object oRockE=GetObjectByTag("pl_cutbldr105");
 object oRockF=GetObjectByTag("pl_cutbldr106");
 object oRockG=GetObjectByTag("pl_cutbldr107");
 object oRockH=GetObjectByTag("pl_cutbldr108");
 object oRockI=GetObjectByTag("pl_cutbldr109");
 object oRockJ=GetObjectByTag("pl_cutbldr110");
 object oRockK=GetObjectByTag("pl_cutbldr111");
 object oRockL=GetObjectByTag("pl_cutbldr112");
 object oRockM=GetObjectByTag("pl_cutbldr113");
 object oRockN=GetObjectByTag("pl_cutbldr114");
 object oRockO=GetObjectByTag("pl_cutbldr115");
 object oRockP=GetObjectByTag("pl_cutbldr116");
 object oRockQ=GetObjectByTag("pl_cutbldr117");
 object oRockR=GetObjectByTag("pl_cutbldr118");
 object oRockS=GetObjectByTag("pl_cutbldr119");
 object oRockT=GetObjectByTag("pl_cutbldr120");
 object oRockU=GetObjectByTag("pl_cutbldr121");
 object oRockV=GetObjectByTag("pl_cutbldr122");
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eHit=EffectDamage(20);
 effect eZap=EffectLinkEffects(eVis,eHit);
 //effect eSummonA=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 //effect eSummonB=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);


 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(OBJECT_SELF,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else //if (nWeather==WEATHER_CLEAR)
  {
   SetWeather(OBJECT_SELF,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone < 1)
  {
   //Cutscene Setup
   AssignCommand(oPC,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
   CutSetActiveCutsceneForObject(oGnollA,CUTN);
   CutSetActiveCutsceneForObject(oGnollB,CUTN);
   CutSetActiveCutsceneForObject(oDemonA,CUTN);
   CutSetActiveCutsceneForObject(oDemonB,CUTN);
   CutSetActiveCutsceneForObject(oDemonC,CUTN);
   CutSetActiveCutsceneForObject(oDemonD,CUTN);
   CutSetActiveCutsceneForObject(oRockA,CUTN);
   CutSetActiveCutsceneForObject(oRockB,CUTN);
   CutSetActiveCutsceneForObject(oRockC,CUTN);
   CutSetActiveCutsceneForObject(oRockD,CUTN);
   CutSetActiveCutsceneForObject(oRockE,CUTN);
   CutSetActiveCutsceneForObject(oRockF,CUTN);
   CutSetActiveCutsceneForObject(oRockG,CUTN);
   CutSetActiveCutsceneForObject(oRockH,CUTN);
   CutSetActiveCutsceneForObject(oRockI,CUTN);
   CutSetActiveCutsceneForObject(oRockJ,CUTN);
   CutSetActiveCutsceneForObject(oRockK,CUTN);
   CutSetActiveCutsceneForObject(oRockL,CUTN);
   CutSetActiveCutsceneForObject(oRockM,CUTN);
   CutSetActiveCutsceneForObject(oRockN,CUTN);
   CutSetActiveCutsceneForObject(oRockO,CUTN);
   CutSetActiveCutsceneForObject(oRockP,CUTN);
   CutSetActiveCutsceneForObject(oRockQ,CUTN);
   CutSetActiveCutsceneForObject(oRockR,CUTN);
   CutSetActiveCutsceneForObject(oRockS,CUTN);
   CutSetActiveCutsceneForObject(oRockT,CUTN);
   CutSetActiveCutsceneForObject(oRockU,CUTN);
   CutSetActiveCutsceneForObject(oRockV,CUTN);
   CutSetLocation(0.0,oPC);
   CutStoreCameraFacing(0.0,oPC);
   CutJumpToLocation(0.1,oPC,lCutE);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,270.0,5.0,85.0,CAMERA_TRANSITION_TYPE_SNAP);

   //Cutscene
   CutPlayAnimation(3.0,oGnollB,ANIMATION_LOOPING_TALK_PLEADING,6.0);
   CutSpeakString(0.0,oGnollB,"*Growl* Adventurers are approaching quickly, and cutting down any who try to oppose them. We are no match for them. You must appeal to Yeenoghu for aid!.");
   CutSpeakString(7.0,oGnollA,"*Snarl* Here at the sacred stone, we may be able to open a path to Yeenoghu's realm, and summon beasts who will destroy our enemies.");
   CutSetFacingPoint(7.0,oGnollA,"pl_cutbldr101");
   CutPlayAnimation(1.0,oGnollA,ANIMATION_LOOPING_TALK_FORCEFUL,4.0);
   CutSpeakString(0.0,oGnollA,"Yeenoghu! Your people need your aid. Enemies descend on us. Send us the means to destroy them!");
   CutSpeakString(5.0,oGnollB,"*Snarl* Has Yeenoghu heard us? Something is happening...");
   CutApplyEffectToObject2(0.5,DURATION_TYPE_INSTANT,eZap,oRockA);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockB);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockC);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockD);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockE);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockF);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockG);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockH);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockI);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockJ);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockK);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockL);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockM);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockN);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockO);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockP);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockQ);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockR);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockS);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockT);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockU);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,eZap,oRockV);
   CutApplyEffectAtLocation(4.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_GATE,lCutF);
   CutJumpToObject(0.0,oDemonA,oCutA);
   CutJumpToObject(0.0,oDemonB,oCutB);
   CutJumpToObject(0.0,oDemonC,oCutC);
   CutJumpToObject(0.0,oDemonD,oCutD);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_1,GetLocation(oCutA));
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_1,GetLocation(oCutB));
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_1,GetLocation(oCutC));
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_1,GetLocation(oCutD));
   CutSpeakString(3.0,oDemonD,"A path to the Prime has been opened! Now we will kill and destroy everythig here, starting with these weakling gnolls!");
   CutSpeakString(5.0,oGnollB,"*Whimper* This is not exactly the aid we hoped for.");

   //Cutscene Finish
   CutDisableCutscene(CUTN,4.0,0.0,RESTORE_TYPE_NORMAL);
   DelayCommand(42.6,ExecuteScript("s_cutscene003",OBJECT_SELF));
   SetLocalInt(OBJECT_SELF,"CUTDONE",1);
  }
}
