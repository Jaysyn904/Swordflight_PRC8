#include "x2_inc_cutscenep"

int CUTN=1; //3

void main()
{
 object oPC=GetEnteringObject();
 object oAzh=GetObjectByTag("azghulkar001");
 object oKal=GetObjectByTag("kalomas001");
 object oGem=GetObjectByTag("gemarak001");
 object oCutptA=GetObjectByTag("wp_zekcut001");
 object oCutptB=GetObjectByTag("wp_zekcut002");
 location lCutA=GetLocation(oCutptB);
 location lCutB=GetLocation(GetObjectByTag("wp_zekcut003"));
 location lCutC=GetLocation(GetObjectByTag("wp_zekcut004"));
 location lCutD=GetLocation(GetObjectByTag("wp_zekcut005"));
 location lCutE=GetLocation(GetObjectByTag("wp_zekcut006"));
 location lCutF=GetLocation(GetObjectByTag("wp_zekcut007"));
 location lCutG=GetLocation(GetObjectByTag("wp_zekcut008"));
 location lCutH=GetLocation(GetObjectByTag("wp_zekcut009"));
 location lCutI=GetLocation(GetObjectByTag("wp_zekcut010"));
 location lCutJ=GetLocation(GetObjectByTag("wp_zekcut011"));
 location lCutK=GetLocation(GetObjectByTag("wp_zekcut012"));
 location lCutL=GetLocation(GetObjectByTag("wp_zekcut013"));
 location lCutM=GetLocation(GetObjectByTag("wp_zekcut014"));
 location lCutN=GetLocation(GetObjectByTag("wp_zekcut015"));

 if (!GetIsPC(oPC))
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE,TRUE,VANISH);
 CutSetActiveCutsceneForObject(oAzh,CUTN);
 CutSetActiveCutsceneForObject(oKal,CUTN);
 CutSetActiveCutsceneForObject(oGem,CUTN);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,180.0,5.0,85.0,CAMERA_TRANSITION_TYPE_SNAP);

 //Cutscene
 CutSpeakString(3.0,oKal,"Soon our lord Azghulkar will manifest himself at this spot. The barriers holding him grow ever weaker.");
 CutPlayAnimation(0.5,oKal,ANIMATION_FIREFORGET_VICTORY1,0.0);
 CutCreateObject(5.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutB,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutC,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutD,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutE,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutF,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutG,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutH,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutI,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutJ,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutK,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutL,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutM,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutM,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutN,VFX_FNF_GAS_EXPLOSION_FIRE);
 CutCreateObject(2.5,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutB,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutC,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutD,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutE,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutF,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutG,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutH,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutI,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutJ,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutK,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutL,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutM,VFX_FNF_STRIKE_HOLY);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_PLACEABLE,"sparkblue001",lCutN,VFX_FNF_STRIKE_HOLY);
 CutApplyEffectAtLocation(2.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_IMPLOSION,lCutA);
 CutApplyEffectAtLocation(0.5,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_GATE,lCutA);
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SCREEN_SHAKE,lCutA);
 CutJumpToLocation(1.5,oAzh,lCutA);
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutSpeakString(2.5,oAzh,"I am here. Soon I shall be completely free!");
 CutApplyEffectAtLocation(0.5,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutSpeakString(3.0,oKal,"Then you can burn and ravage this city as it deserves!");
 CutSpeakString(4.0,oAzh,"Not yet. Too many powerful archmages and temples would oppose us. Due to your incompetence they have not been distracted as we planned.");
 CutSpeakString(7.0,oKal,"It does not matter...");
 CutSpeakString(3.0,oAzh,"Now, instead of destroying the city, we will need to find allies amongst its factions, many of which will no doubt desire an alliance with one of my power.");
 CutSpeakString(7.0,oKal,"The city and all its factions must die!");
 CutSpeakString(4.0,oAzh,"Perhaps instead of annihilating Calimport I shall lead a Calishite army marauding across the rest of this plane.");
 CutSpeakString(5.0,oGem,"Heh. Sounds good to me.");
 CutSpeakString(3.0,oKal,"No! That is not why...");
 CutSpeakString(3.0,oAzh,"Silence! You shall do as I command.");
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_IMP_FLAME_M,oKal);
 CutPlayAnimation(0.0,oKal,ANIMATION_FIREFORGET_SPASM,0.0);
 //CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_FIRESTORM,lCutA);
 CutSpeakString(4.0,oKal,"I shall...yes, I shall do as you wish.");
 CutSpeakString(3.0,oAzh,"Now, let us speak of this Child of Air you let escape. She may yet undo all our plans.");
 CutSpeakString(5.0,oKal,"I have already hired assassins and dispatched them to seek her out.");
 CutSpeakString(5.0,oAzh,"Hire more! We can take no chances where she and the sword are concerned.");

 //Cutscene Finish
 CutDisableCutscene(CUTN,6.0,0.0,RESTORE_TYPE_NONE);
 DelayCommand(80.01,ExecuteScript("s_cutscene003",OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"CUTDONE",1);

}
 /*Alternate Cutscene
 object oPC=GetEnteringObject();
 object oAzh=GetObjectByTag("azghulkar001");
 object oKal=GetObjectByTag("kalomas001");
 object oGem=GetObjectByTag("gemarak001");
 object oCutptA=GetObjectByTag("wp_zekcut001");
 object oCutptB=GetObjectByTag("wp_zekcut002");
 location lCutA=GetLocation(oCutptB);

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE,TRUE,VANISH);
 CutSetActiveCutsceneForObject(oAzh,CUTN);
 CutSetActiveCutsceneForObject(oKal,CUTN);
 CutSetActiveCutsceneForObject(oGem,CUTN);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,180.0,5.0,85.0,CAMERA_TRANSITION_TYPE_SNAP);

 //Cutscene
 CutSpeakString(3.0,oKal,"Now the barriers collapse. Azghulkar shall walk this plane once more!");
 CutPlayAnimation(0.5,oKal,ANIMATION_FIREFORGET_VICTORY1,0.0);
 CutApplyEffectAtLocation(2.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_GREATER_RUIN,lCutA);
 CutApplyEffectAtLocation(0.5,oPC,DURATION_TYPE_INSTANT,VFX_FNF_IMPLOSION,lCutA);
 CutApplyEffectAtLocation(0.5,oPC,DURATION_TYPE_INSTANT,VFX_FNF_GAS_EXPLOSION_FIRE,lCutA);
 CutApplyEffectAtLocation(0.5,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_GATE,lCutA);
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SCREEN_SHAKE,lCutA);
 CutJumpToLocation(1.5,oAzh,lCutA);
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutApplyEffectAtLocation(1.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_SPECIAL_RED_ORANGE,lCutA);
 CutSpeakString(2.5,oAzh,"At last! I am free!");
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_GAS_EXPLOSION_FIRE,lCutA);
 CutSpeakString(3.0,oKal,"Now let us burn and ravage this city as it deserves!");
 CutSpeakString(4.0,oAzh,"Not yet. Too many powerful archmages and temples would oppose us. Due to your incompetence they have not been distracted as we planned.");
 CutSpeakString(7.0,oKal,"It does not matter...");
 CutSpeakString(3.0,oAzh,"Now, instead of destroying the city, we will need to find allies amongst its factions, many of which will no doubt desire an alliance with one of my power.");
 CutSpeakString(7.0,oKal,"The city and all its factions must die!");
 CutSpeakString(3.0,oAzh,"Perhaps instead of annihilating Calimport I shall lead a Calishite army marauding across the rest of this plane.");
 CutSpeakString(5.0,oGem,"Heh. Sounds good to me.");
 CutSpeakString(3.0,oKal,"No! That is not why...");
 CutSpeakString(3.0,oAzh,"Silence! You shall do as I command.");
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_GAS_EXPLOSION_FIRE,lCutA);
 CutSpeakString(4.0,oKal,"I shall...yes, I shall do as you wish.");
 CutSpeakString(3.0,oAzh,"Now, let us speak of this Child of Air you let escape. She may yet undo all our plans.");
 CutSpeakString(5.0,oKal,"I have already hired assassins and dispatched them to seek her out.");
 CutSpeakString(5.0,oAzh,"Hire more! We can take no chances where she and the sword are concerned.");

 //Cutscene Finish
 CutDisableCutscene(CUTN,6.0,0.0,RESTORE_TYPE_NONE);
 DelayCommand(73.01,ExecuteScript("s_cutscene003",OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"CUTDONE",1);*/
