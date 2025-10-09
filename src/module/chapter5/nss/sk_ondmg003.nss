void main()
{
 object oSelf=OBJECT_SELF;
 string sName=GetName(oSelf);
 string sTag=GetStringLeft(GetTag(oSelf),4);
 object oHealer=GetNearestObjectByTag("pl_heal"+sTag);
 //object oAux=GetNearestObjectByTag("pl_heal"+sTag+"_aux");
 effect eBeam=EffectBeam(VFX_BEAM_DISINTEGRATE,oHealer,BODY_NODE_CHEST);
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_G);
 effect eHeal=EffectHeal(48+d6(6));

   if(GetIsObjectValid(oHealer))
    {
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oSelf,3.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oSelf);
     SpeakString("A beam shoots from a nearby pillar, and appears to heal the "+sName+"'s wounds. It will be difficult for you to kill the creature so long as the pillar remains intact.");
    }

   ExecuteScript("nw_c2_default6",oSelf);

}
