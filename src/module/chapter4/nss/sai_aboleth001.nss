//Custom AI Script for Aboleth Messenger
//Based on "x2_ai_demo"
//Has him open battle with pre-cast buffs & spawn projection

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1,CREATURE_TYPE_PERCEPTION,PERCEPTION_SEEN);
      vector vSelf=GetPosition(OBJECT_SELF);
      object oArea=GetArea(OBJECT_SELF);
      float fSpwnA=vSelf.x+8.0;
      float fSpwnB=vSelf.x-8.0;
      float fSpwnC=vSelf.y+8.0;
      float fSpwnD=vSelf.y-8.0;
      float fSpwnE=vSelf.x+6.0;
      float fSpwnF=vSelf.x-6.0;
      float fSpwnG=vSelf.x+5.0;
      float fSpwnH=vSelf.x-5.0;
      location lSpwnA=Location(oArea,Vector(fSpwnA,vSelf.y,vSelf.z),270.0);
      location lSpwnB=Location(oArea,Vector(fSpwnB,vSelf.y,vSelf.z),270.0);
      location lSpwnC=Location(oArea,Vector(vSelf.x,fSpwnC,vSelf.z),270.0);
      location lSpwnD=Location(oArea,Vector(vSelf.x,fSpwnD,vSelf.z),270.0);
      location lSpwnE=Location(oArea,Vector(fSpwnE,vSelf.y,vSelf.z),270.0);
      location lSpwnF=Location(oArea,Vector(fSpwnF,vSelf.y,vSelf.z),270.0);
      location lSpwnG=Location(oArea,Vector(fSpwnG,vSelf.y,vSelf.z),270.0);
      location lSpwnH=Location(oArea,Vector(fSpwnH,vSelf.y,vSelf.z),270.0);
      effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

      if (GetLocalInt(OBJECT_SELF,"SUMMONDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"SUMMONDONE",TRUE);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa004",lSpwnA);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa005",lSpwnB);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lSpwnC);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnD);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lSpwnD);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnE);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lSpwnE);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnF);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lSpwnF);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnG);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lSpwnG);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnH);
        CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lSpwnH);
       }

      if (GetIsObjectValid(oTarget))
        ActionAttack(oTarget);

      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
