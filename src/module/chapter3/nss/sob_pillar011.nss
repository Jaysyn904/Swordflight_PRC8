void main()
{
 int nEvent=GetUserDefinedEventNumber();
 location lSelf=GetLocation(OBJECT_SELF);
 //effect eAOE;
 object oCloud;
 int nCount=1;
 effect eVis=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_ACID);
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
 effect eAcid=EffectLinkEffects(eCloud,eVis);

 oCloud=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

 if (nEvent==100)
  {
   location lAcidA=GetLocation(GetObjectByTag("wp_glabcloud021"));
   location lAcidB=GetLocation(GetObjectByTag("wp_glabcloud022"));
   location lAcidC=GetLocation(GetObjectByTag("wp_glabcloud023"));
   location lAcidD=GetLocation(GetObjectByTag("wp_glabcloud024"));
   location lAcidE=GetLocation(GetObjectByTag("wp_glabcloud025"));
   location lAcidF=GetLocation(GetObjectByTag("wp_glabcloud026"));
   location lAcidG=GetLocation(GetObjectByTag("wp_glabcloud027"));
   location lAcidH=GetLocation(GetObjectByTag("wp_glabcloud028"));
   location lAcidI=GetLocation(GetObjectByTag("wp_glabcloud029"));

   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidF);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidG);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidH);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidI);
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

   SetLocalInt(OBJECT_SELF,"ACTIVATED",FALSE);
  }
}
