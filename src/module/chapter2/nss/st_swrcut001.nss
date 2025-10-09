#include "x2_inc_cutscenep"

int CUTN=1; //11 SetLocalInt(oObject, "nCutsceneNumber", nCutNum);

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetEnteringObject();
 object oRat=GetObjectByTag("specwererat102");
 object oCutptA=GetObjectByTag("wp_swrjump601");
 object oCutptB=GetObjectByTag("wp_swrjump602");
 object oCutptC=GetObjectByTag("wp_swrnote601");
 object oCutptD=GetObjectByTag("wp_swrjump603");
 object oDoor=GetObjectByTag("dr_sewerdoor601");
 effect eMorph=EffectPolymorph(POLYMORPH_TYPE_WERERAT);
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oZag=GetObjectByTag("zagash001");
 location lHenchpt=GetLocation(oCutptD);

 if (!GetIsPC(oPC))
  return;

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oRat,ClearAllActions());

 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oRat,CUTN);
 CutSetActiveCutsceneForObject(oDoor,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
 CutStoreCameraFacing(0.0,oPC);
 CutBlackScreen(0.0,oPC);
 CutJumpToObject(0.0,oPC,oCutptA);
 CutJumpToObject(0.0,oRat,oCutptB);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,0.0,8.0,80.0,CAMERA_TRANSITION_TYPE_MEDIUM);   //0.0,9.0,80.0

 //Cutscene
 CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
 CutApplyEffectToObject(6.0,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_UNDEAD,oRat);
 CutApplyEffectToObject2(0.0,DURATION_TYPE_PERMANENT,eMorph,oRat);
 CutSpeakString(3.0,oRat,"I do hope you are as prepared as you think for all the trolls and other nasty things we've lured into this section of the sewers.");
 CutSpeakString(6.0,oRat,"If not, you'll have a hard time running away.");
 CutActionCloseDoor(1.0,oDoor,oDoor);
 CutActionMoveToLocation(2.0,oRat,GetLocation(oCutptC),TRUE);
 CutDisableCutscene(CUTN,0.5,0.0,RESTORE_TYPE_NONE);

 //End
 DelayCommand(19.0,SetLocked(oDoor,TRUE));
 DelayCommand(19.0,AddJournalQuestEntry("j_swrtrapB",1,oPC));
 DelayCommand(19.5,SetIsTemporaryEnemy(oPC,oRat));
 SetLocalInt(oRat,"NW_LYCANTHROPE",1);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 SetPlotFlag(oRat,FALSE);

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   DelayCommand(20.5,AssignCommand(oKel,SpeakString("It seems Ilmater intends a more severe trial for us than anticipated. So it often is, and we must be ready to accept such challenges.")));

   if (GetDistanceBetween(oKel,oPC) > 5.0)
    DelayCommand(20.6,AssignCommand(oKel,JumpToLocation(lHenchpt)));
  }

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   DelayCommand(20.5,AssignCommand(oChel,SpeakString("Well that's kind of annoying.")));

   if (GetDistanceBetween(oChel,oPC) > 5.0)
    DelayCommand(20.6,AssignCommand(oChel,JumpToLocation(lHenchpt)));
  }

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   DelayCommand(20.5,AssignCommand(oTalu,SpeakString("An unfortunate development. Let us hope we prove more formidable than these wererats expected against whatever lies ahead.")));

   if (GetDistanceBetween(oTalu,oPC) > 5.0)
    DelayCommand(20.7,AssignCommand(oTalu,JumpToLocation(lHenchpt)));
  }

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   DelayCommand(20.5,AssignCommand(oSnaj,SpeakString("*Growl* Should have suspected, sewer guy not smell right...but nothing in sewers smells right.")));

   if (GetDistanceBetween(oSnaj,oPC) > 5.0)
    DelayCommand(20.7,AssignCommand(oSnaj,JumpToLocation(lHenchpt)));
  }

 if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  {
   DelayCommand(20.5,AssignCommand(oZag,SpeakString("What insolence, attempting to trick me! Were I at my full power, I could blast this door aside easily.")));

   if (GetDistanceBetween(oZag,oPC) > 5.0)
    DelayCommand(20.7,AssignCommand(oZag,JumpToLocation(lHenchpt)));
  }

 if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN && GetDistanceBetween(oBar,oPC) > 5.0)
  {
   DelayCommand(20.8,AssignCommand(oBar,JumpToLocation(lHenchpt)));
  }
}
