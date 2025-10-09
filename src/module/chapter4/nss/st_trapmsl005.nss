void main()
{
 object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1);
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nField=GetLocalInt(oArea,"INFIELD"+sID);
 effect eBeam=EffectBeam(VFX_BEAM_DISINTEGRATE,OBJECT_SELF,BODY_NODE_CHEST);
 effect eHitA=EffectDamage(d6(7),DAMAGE_TYPE_NEGATIVE);
 effect eHitB=EffectDamage(d6(7));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 /*int nStatus=GetLocalInt(OBJECT_SELF,"ACTIVE");

 if (nStatus==FALSE)
  return;*/

 if (nField < 1)
  return;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oTarget,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
 DelayCommand(6.0,ExecuteScript("st_trapmsl005",OBJECT_SELF));

 if (nDone==FALSE)
  {
   SpeakString("A bolt of energy shoots out from here!");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
