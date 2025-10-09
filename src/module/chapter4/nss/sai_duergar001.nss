//Custom AI Script for Duergar Leader
//Based on "x2_ai_demo"
//Has him open battle with some pre-cast buffs & spawn reinforcements

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1,CREATURE_TYPE_PERCEPTION,PERCEPTION_SEEN);
      object oArea=GetArea(OBJECT_SELF);
      vector vSelf=GetPosition(OBJECT_SELF);
      float fSpwnA=vSelf.x+12.0;
      float fSpwnB=vSelf.x-12.0;
      float fSpwnC=vSelf.y+12.0;
      float fSpwnD=vSelf.y-12.0;
      location lSpwnA=Location(oArea,Vector(fSpwnA,vSelf.y,vSelf.z),270.0);
      location lSpwnB=Location(oArea,Vector(fSpwnB,vSelf.y,vSelf.z),270.0);
      location lSpwnC=Location(oArea,Vector(vSelf.x,fSpwnC,vSelf.z),270.0);
      location lSpwnD=Location(oArea,Vector(vSelf.x,fSpwnD,vSelf.z),270.0);
      int nLevel=GetHitDice(oTarget);

      if (GetLocalInt(OBJECT_SELF,"BUFFDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"BUFFDONE",TRUE);
        ActionCastSpellAtObject(SPELL_DISPLACEMENT,OBJECT_SELF,METAMAGIC_ANY,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_DEATH_ARMOR,OBJECT_SELF,METAMAGIC_ANY,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_REGENERATE,OBJECT_SELF,METAMAGIC_ANY,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_SPELL_MANTLE,OBJECT_SELF,METAMAGIC_ANY,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        CreateObject(OBJECT_TYPE_CREATURE,"duergar001",lSpwnA);
        CreateObject(OBJECT_TYPE_CREATURE,"duergar002",lSpwnB);
        CreateObject(OBJECT_TYPE_CREATURE,"duergar003",lSpwnC);
        CreateObject(OBJECT_TYPE_CREATURE,"duergar003",lSpwnD);

        if (nLevel > 27)
         {
          switch (d2())
           {
            case 1:
            CreateObject(OBJECT_TYPE_CREATURE,"duergar004",lSpwnA);
            break;

            case 2:
            CreateObject(OBJECT_TYPE_CREATURE,"duergar005",lSpwnA);
            break;
           }
         }

        if (nLevel > 29)
         CreateObject(OBJECT_TYPE_CREATURE,"duergar006",lSpwnD);

        FloatingTextStringOnCreature("More Duergar emerge out of the shadows as combat begins.",OBJECT_SELF);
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
