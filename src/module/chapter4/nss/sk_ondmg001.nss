//Incorporates ShaDoOow's System for Devastating Critical Immunity - Set to Immortal and use code from "sh_devimmunity"in OnDamaged Script
//Note Immortality makes creature immune to other instant death effects as well

void main()
{
 object oSelf=OBJECT_SELF;
 string sNameA=GetName(oSelf);
 string sTag=GetStringRight(GetTag(oSelf),3);
 object oHealer=GetNearestObjectByTag("pl_heal"+sTag);
 //object oAux=GetNearestObjectByTag("pl_heal"+sTag+"_aux");
 effect eBeam=EffectBeam(VFX_BEAM_EVIL,oHealer,BODY_NODE_CHEST);
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_G);
 effect eHeal=EffectHeal(48+d6(6));
 string sNameB=GetName(oHealer);

 if(GetCurrentHitPoints(oSelf) == 1 && GetTotalDamageDealt() > 0)
  {
   SetImmortal(oSelf,FALSE);
   AssignCommand(GetLastDamager(oSelf),ApplyEffectToObject(DURATION_TYPE_INSTANT,SupernaturalEffect(EffectDeath()),oSelf));
  }

 else
  {
   if(GetIsObjectValid(oHealer))
    {
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oSelf,3.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oSelf);
     SpeakString("A beam shoots from a nearby "+sNameB+", and appears to heal the "+sNameA+"'s wounds. It is doubtful you will be able to kill this foe so long as the "+sNameB+" remains intact.");
    }

   ExecuteScript("nw_c2_default6",oSelf);
  }
}
