void main()
{
 object oPC=GetLastUsedBy();//GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 effect eDispel=EffectVisualEffect(VFX_IMP_DISPEL);
 object oWallA=GetObjectByTag("pl_drsgwall001");
 object oWallB=GetObjectByTag("pl_drgswall002");
 object oWardA=GetObjectByTag("pl_drgsward001");
 object oWardB=GetObjectByTag("pl_drgsward002");
 object oWardC=GetObjectByTag("pl_drgsward003");
 object oWardD=GetObjectByTag("pl_drgsward004");
 object oWardE=GetObjectByTag("pl_drgsward005");
 object oWardF=GetObjectByTag("pl_drgsward006");
 int nXP=GetJournalQuestExperience("j_tkeep");
 object oKag=GetObjectByTag("kagashvar001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDone==TRUE)
  SpeakString("The pillar has been deactivated. Further attempts to operate it do not appear to do anything.");

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(GetModule(),"DRAGONQUEST",4);
   SetLocalInt(oKag,"PCTALK",1);
   AddJournalQuestEntry("j_tkeep",4,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oWardA));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oWardB));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oWardC));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oWardD));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oWardE));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oWardF));
   DestroyObject(oWallA);
   DestroyObject(oWallB);
   DestroyObject(oWardA);
   DestroyObject(oWardB);
   DestroyObject(oWardC);
   DestroyObject(oWardD);
   DestroyObject(oWardE);
   DestroyObject(oWardF);
   SpeakString("You have deactivated the final pillar and removed all the wards containing Kagashvar, until now held prionser by the dragon Tarakondazum.");
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

   if (fQuest > 2.1)
    AddJournalQuestEntry("j_tkeepB",2,oPC);
  }
}
