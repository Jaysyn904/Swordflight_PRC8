void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nXP=25+nSkill;
 vector vSelf=GetPosition(OBJECT_SELF);
 float fSpwnA=vSelf.x+4.0;
 float fSpwnB=vSelf.x-4.0;
 float fSpwnC=vSelf.y+4.0;
 float fSpwnD=vSelf.y-4.0;
 location lSpwnA=Location(GetArea(OBJECT_SELF),Vector(fSpwnA,vSelf.y,vSelf.z),270.0);
 location lSpwnB=Location(GetArea(OBJECT_SELF),Vector(fSpwnB,vSelf.y,vSelf.z),180.0);
 location lSpwnC=Location(GetArea(OBJECT_SELF),Vector(vSelf.x,fSpwnC,vSelf.z),90.0);
 location lSpwnD=Location(GetArea(OBJECT_SELF),Vector(vSelf.x,fSpwnD,vSelf.z),0.0);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 PlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,3.0);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnD);
 CreateObject(OBJECT_TYPE_PLACEABLE,"butterfly001",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"butterfly001",lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"butterfly001",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"butterfly001",lSpwnD,TRUE);
 SendMessageToPC(oPC,"You observed some interesting magic.");
 GiveXPToCreature(oPC,nXP);
}
