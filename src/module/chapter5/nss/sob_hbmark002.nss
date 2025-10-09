void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 float fDist=GetDistanceBetween(oPC,OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 effect eBeam=EffectBeam(VFX_BEAM_ODD,OBJECT_SELF,BODY_NODE_CHEST);
 effect eActive=EffectVisualEffect(VFX_FNF_DISPEL);
 location lPit=GetLocation(GetObjectByTag("wp_acidpit001"));
 int nCount=GetLocalInt(OBJECT_SELF,"COUNTDOWN");
 int nSpeak=GetLocalInt(GetModule(),"TELACTIVEC");

 if (fDist < 2.51)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eActive,GetLocation(OBJECT_SELF));
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPC,2.0);
   AssignCommand(oPC,ClearAllActions());
   DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC));
   DelayCommand(2.0,AssignCommand(oPC,JumpToLocation(lPit)));

   if (nSpeak < 1)
    SetLocalInt(GetModule(),"TELACTIVEC",1);
  }

 if (nCount==4)
  SignalEvent(OBJECT_SELF,EventUserDefined(100));

 else
  SetLocalInt(OBJECT_SELF,"COUNTDOWN",nCount+1);
}
