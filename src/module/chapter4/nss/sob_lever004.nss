void main()
{
 int nEvent=GetUserDefinedEventNumber();
 location lSelf=GetLocation(OBJECT_SELF);
 //effect eAOE;
 object oWall;
 int nCount=1;
 //effect eVis=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_ACID);
 effect eWallA=EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****");
 effect eWallB=EffectAreaOfEffect(AOE_PER_WALLBLADE,"ss_bladewall001","ss_bladewall002","****");
 location lWallA=GetLocation(GetObjectByTag("wp_xerxbarrier001"));
 location lWallB=GetLocation(GetObjectByTag("wp_xerxbarrier002"));
 location lWallC=GetLocation(GetObjectByTag("wp_xerxbarrier003"));
//effect eAcid=EffectLinkEffects(eCloud,eVis);

 oWall=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

 if (nEvent==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallA,lWallC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWallB,lWallC);
   SetLocalInt(OBJECT_SELF,"ACTIVATED",TRUE);
  }

 if (nEvent==101)
  {
   while (nCount < 76)
    {
     if (GetAreaOfEffectCreator(oWall)==OBJECT_SELF)
      {
       DestroyObject(oWall);
      }

     nCount=nCount+1;
     oWall=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);
    }

   SetLocalInt(OBJECT_SELF,"ACTIVATED",FALSE);
  }
}
