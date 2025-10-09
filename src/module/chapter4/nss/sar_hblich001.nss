void main()
{
 object oLich=GetObjectByTag("xerxkatun001");
 object oArea=GetObjectByTag("ar_uxerx006");
 int nLocate=GetLocalInt(oArea,"INFIELD201");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 location lJump=GetLocation(GetObjectByTag("wp_lichjump001"));
 int nDone=GetLocalInt(OBJECT_SELF,"JUMPDONE");

 if (nDone==TRUE)
  return;

 if (nLocate < 1)
  return;

 if (!GetIsDead(oLich))
  {
   AssignCommand(oLich,JumpToLocation(lJump));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lJump);
   SetLocalInt(OBJECT_SELF,"JUMPDONE",TRUE);
  }
}
