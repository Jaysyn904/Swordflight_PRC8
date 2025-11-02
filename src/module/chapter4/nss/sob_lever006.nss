void main()
{
 int nEvent=GetUserDefinedEventNumber();
 location lSelf=GetLocation(OBJECT_SELF);
 //effect eAOE;
 object oCloud;
 int nCount=1;
 effect eVis=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_ACID);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGKILL,"ss_acidfog004","ss_acidfog005","****");
 effect eAcid=EffectLinkEffects(eCloud,eVis);
 effect eWallA=EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****");
 effect eWallB=EffectAreaOfEffect(AOE_PER_WALLBLADE,"ss_bladewall001","ss_bladewall002","****");
 location lWallD=GetLocation(GetObjectByTag("wp_xerxbarrier004"));
 location lWallE=GetLocation(GetObjectByTag("wp_xerxbarrier005"));
 object oZap=GetObjectByTag("pl_zapxerx001");

 oCloud=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

 if (nEvent==100)
  {

   location lAcidA=GetLocation(GetNearestObjectByTag("wp_xerxcloud001"));
   location lAcidB=GetLocation(GetNearestObjectByTag("wp_xerxcloud002"));
   location lAcidC=GetLocation(GetNearestObjectByTag("wp_xerxcloud003"));
   location lAcidD=GetLocation(GetNearestObjectByTag("wp_xerxcloud004"));
   location lAcidE=GetLocation(GetNearestObjectByTag("wp_xerxcloud005"));
   location lAcidF=GetLocation(GetNearestObjectByTag("wp_xerxcloud006"));
   location lAcidG=GetLocation(GetNearestObjectByTag("wp_xerxcloud007"));
   location lAcidH=GetLocation(GetNearestObjectByTag("wp_xerxcloud008"));
   location lAcidI=GetLocation(GetNearestObjectByTag("wp_xerxcloud009"));
   location lAcidJ=GetLocation(GetNearestObjectByTag("wp_xerxcloud010"));
   location lAcidK=GetLocation(GetNearestObjectByTag("wp_xerxcloud011"));
   location lAcidL=GetLocation(GetNearestObjectByTag("wp_xerxcloud012"));
   location lAcidM=GetLocation(GetNearestObjectByTag("wp_xerxcloud013"));
   location lAcidN=GetLocation(GetNearestObjectByTag("wp_xerxcloud014"));
   location lAcidO=GetLocation(GetNearestObjectByTag("wp_xerxcloud015"));

   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidF);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidG);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidH);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidI);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidJ);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidK);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidL);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidM);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidN);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidO);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallE);
   SetLocalInt(oZap,"DEACTIVATE",FALSE);
   SetLocalInt(OBJECT_SELF,"ACTIVATED",TRUE);
  }

 if (nEvent==101)
  {
   while (nCount < 76)
    {
     if (GetAreaOfEffectCreator(oCloud)==OBJECT_SELF)
      {
       DestroyObject(oCloud);
      }

     nCount=nCount+1;
     oCloud=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);
    }

   SetLocalInt(oZap,"DEACTIVATE",TRUE);
   SetLocalInt(OBJECT_SELF,"ACTIVATED",FALSE);
  }
}
