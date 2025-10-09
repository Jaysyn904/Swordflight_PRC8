void main()
{
 object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1);
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nStatus=GetLocalInt(OBJECT_SELF,"ACTIVE");
 int nField=GetLocalInt(oArea,"INFIELD"+sID);
 effect eBeam=EffectBeam(VFX_BEAM_COLD,OBJECT_SELF,BODY_NODE_CHEST);
 effect eHitA=EffectDamage(d6(16),DAMAGE_TYPE_COLD);
 effect eHitB=EffectDamage(d6());

 if (nStatus==FALSE)
  return;

 if (nField < 1)
  return;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oTarget,3.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
 DelayCommand(6.0,ExecuteScript("st_trapmsl006",OBJECT_SELF));
}
