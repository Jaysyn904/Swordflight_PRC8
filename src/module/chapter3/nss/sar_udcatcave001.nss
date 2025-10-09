void main()
{
 int nEvent = GetUserDefinedEventNumber();

 if(nEvent==100)
  {
   //effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"nw_s0_acidfoga","nw_s0_acidfogc","nw_s0_acidfogb");
   effect eAcid=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");
   object oDoorA=GetObjectByTag("dr_catcave012");
   object oDoorB=GetObjectByTag("dr_catcave013");
   location lAcidA=GetLocation(GetObjectByTag("wp_acidcloud001"));
   location lAcidB=GetLocation(GetObjectByTag("wp_acidcloud002"));
   location lAcidC=GetLocation(GetObjectByTag("wp_acidcloud003"));
   location lAcidD=GetLocation(GetObjectByTag("wp_acidcloud004"));
   location lAcidE=GetLocation(GetObjectByTag("wp_acidcloud005"));
   location lAcidF=GetLocation(GetObjectByTag("wp_acidcloud006"));
   location lAcidG=GetLocation(GetObjectByTag("wp_acidcloud007"));
   location lAcidH=GetLocation(GetObjectByTag("wp_acidcloud008"));
   location lAcidI=GetLocation(GetObjectByTag("wp_acidcloud009"));
   //location lAcidJ=GetLocation(GetObjectByTag("wp_acidcloud010"));
   //location lAcidK=GetLocation(GetObjectByTag("wp_acidcloud011"));
   //effect eWall=EffectAreaOfEffect(AOE_PER_WALLFIRE,"nw_s0_wallfirea","nw_s0_wallfirec","****");
   effect eWall=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****"));
   //effect eBlade=EffectAreaOfEffect(AOE_PER_WALLBLADE,"nw_s0_bladebara","nw_s0_bladebarc","****");
   effect eBlade=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_WALLBLADE,"ss_bladewall001","ss_bladewall002","****"));
   location lWallA=GetLocation(GetObjectByTag("wp_firewall001"));
   location lWallB=GetLocation(GetObjectByTag("wp_firewall002"));

   SetLocked(oDoorA,FALSE);
   SetLocked(oDoorB,FALSE);
   AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
   AssignCommand(oDoorA,ActionOpenDoor(oDoorB));
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidD);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidE);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidF);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidG);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidH);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidI);
   //ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidJ);
   //ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eAcid,lAcidK);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWall,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eBlade,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWall,lWallB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eBlade,lWallB);
   //CreateObject(OBJECT_TYPE_PLACEABLE,"pl_zaphazard001",GetLocation(GetObjectByTag("wp_zaphazard001")));
  }

 if(nEvent==101)
  {
   object oDryad=GetObjectByTag("dryad002");
   object oDoorC=GetObjectByTag("dr_catcave010");
   object oDoorD=GetObjectByTag("dr_catcave011");
   effect eBlades=EffectVisualEffect(VFX_FNF_SWINGING_BLADE);
   effect eBlood=EffectVisualEffect(VFX_COM_CHUNK_RED_MEDIUM);
   effect eDeath=SupernaturalEffect(EffectDeath());
   location lDryad=GetLocation(oDryad);


   SetPlotFlag(oDryad,FALSE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlades,lDryad);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oDryad);
   DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oDryad));
   SetLocked(oDoorC,FALSE);
   SetLocked(oDoorD,FALSE);
   AssignCommand(oDoorC,ActionOpenDoor(oDoorC));
   AssignCommand(oDoorD,ActionOpenDoor(oDoorD));
  }
}
