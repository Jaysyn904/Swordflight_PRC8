#include "x2_inc_cutscenep"

int CUTN=1; //1

void main()
{
 object oPC=GetEnteringObject();
 object oAzh=GetObjectByTag("azghulkar102");
 object oKal=GetObjectByTag("kalomas102");
 object oLch=GetObjectByTag("trlich102");
 object oNob=GetObjectByTag("zekcutnob101");
 object oCutptA=GetObjectByTag("wp_zekcut016");
 object oCutptB=GetObjectByTag("wp_zekcut017");
 location lCutA=GetLocation(oCutptB);
 location lCutB=GetLocation(GetObjectByTag("wp_zekcut018"));
 location lCutC=GetLocation(GetObjectByTag("wp_zekcut019"));
 location lCutD=GetLocation(GetObjectByTag("wp_zekcut020"));
 location lCutE=GetLocation(GetObjectByTag("wp_zekcut021"));
 location lCutF=GetLocation(GetObjectByTag("wp_zekcut022"));
 location lCutG=GetLocation(GetObjectByTag("wp_zekcut023"));
 location lCutH=GetLocation(GetObjectByTag("wp_zekcut024"));
 location lCutI=GetLocation(GetObjectByTag("wp_zekcut025"));
 location lCutJ=GetLocation(GetObjectByTag("wp_zekcut026"));
 location lCutK=GetLocation(GetObjectByTag("wp_zekcut027"));
 location lCutL=GetLocation(GetObjectByTag("wp_zekcut028"));
 location lCutM=GetLocation(GetObjectByTag("wp_zekcut029"));
 location lCutN=GetLocation(GetObjectByTag("wp_zekcut030"));
 location lCutO=GetLocation(GetObjectByTag("wp_zekcut031"));

 if (!GetIsPC(oPC))
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE,TRUE,VANISH);
 CutSetActiveCutsceneForObject(oAzh,CUTN);
 CutSetActiveCutsceneForObject(oKal,CUTN);
 CutSetActiveCutsceneForObject(oLch,CUTN);
 CutSetActiveCutsceneForObject(oNob,CUTN);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,180.0,5.0,85.0,CAMERA_TRANSITION_TYPE_SNAP); //180.0,5.0,85.0

 //Cutscene
 CutSpeakString(3.0,oKal,"So you return? My lord Azghulkar shall manifest here and speak to you again. We must hope you have learned your lesson.");
 CutPlayAnimation(0.5,oKal,ANIMATION_FIREFORGET_VICTORY1,0.0);
 CutCreateObject(4.0,oPC,OBJECT_TYPE_PLACEABLE,"pl_flame001",lCutB,VFX_FNF_GAS_EXPLOSION_FIRE);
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
 CutSpeakString(2.5,oAzh,"I return. Have you now decided whether you wish to be the first to feel my wrath when I am free, or see it directed against others?");
 CutApplyEffectAtLocation(0.5,oPC,DURATION_TYPE_INSTANT,VFX_COM_HIT_FIRE,lCutA);
 CutSpeakString(5.0,oLch,"I think we can find other targets for your wrath, that would serve the interests of us both.");
 CutSpeakString(5.0,oAzh,"I think that is very likely true. Of course, it depends what resources you propose to put at my disposal.");
 CutSpeakString(5.0,oLch,"To discuss that, I have brought this man, a representative of Ralen el Pesarkhal, Syl-Pasha of Calimshan. He will have much to say about what aid we can provide to you.");
 CutActionMoveToLocation(4.0,oNob,lCutO,FALSE);
 CutSetFacingPoint(2.5,oNob,"wp_zekcut027");
 CutSetFacingPoint(1.5,oAzh,"wp_zekcut027");
 CutSpeakString(2.0,oNob,"Gree...Greetings! Most noble Azhulgar, I mean Azghulkar...");
 CutPlayAnimation(0.0,oNob,ANIMATION_FIREFORGET_BOW,0.0);
 CutSpeakString(6.0,oAzh,"Ah, someone I can actually kill if I dislike what I hear. This seems a most promising development.");
 CutSpeakString(4.0,oNob,"I...I don't think you will be displeased, mighty Azghulkar. The Syl-Pasha and the Twisted Rune have much to offer you.");
 CutPlayAnimation(0.0,oNob,ANIMATION_LOOPING_TALK_PLEADING,2.0);
 CutSpeakString(5.0,oAzh,"Good, I certainly hope so. Let us hear what you can provide me...");

 //Cutscene Finish
 CutDisableCutscene(CUTN,5.0,0.0,RESTORE_TYPE_NONE);
 DelayCommand(62.01,ExecuteScript("s_cutscene002",OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"CUTDONE",1);
}
