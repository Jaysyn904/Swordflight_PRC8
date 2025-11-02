void main()
{
 //object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 object oPC=GetFirstPC();
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 int nRndA=Random(4)+1;
 int nRndB=Random(8)+1;
 int nRndC=Random(3)+1;
 int nRndD=Random(5)+1;
 int nCount=GetLocalInt(OBJECT_SELF,"GATECOUNT");
 string sID="wp_ablcmbt00"+IntToString(nRndA);
 object oSpwn=GetNearestObjectByTag(sID);
 location lSpwn=GetLocation(oSpwn);
 string sCritter;
 string sKuo="kuotoa00"+IntToString(nRndB);
 object oArea=GetArea(OBJECT_SELF);
 int nCombat=GetLocalInt(oArea,"COMBAT");
 object oZar=GetObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARALA");
 effect eZap=EffectVisualEffect(VFX_IMP_LIGHTNING_M);

 if (nRndC==1)
  sCritter=sKuo;

 else
  sCritter="servitor001";

 if (!GetIsDead(OBJECT_SELF) && nCombat==TRUE && nZar==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oZar);
   AssignCommand(oZar,ActionPlayAnimation(ANIMATION_FIREFORGET_SPASM));
  }

 if (!GetIsDead(OBJECT_SELF) && nCombat==TRUE && nRndD < 3 && nCount < 33 && GetTag(GetArea(oPC))==GetTag(oArea))
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
   CreateObject(OBJECT_TYPE_CREATURE,sCritter,lSpwn);
   SetLocalInt(OBJECT_SELF,"GATECOUNT",nCount+1);
  }

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
