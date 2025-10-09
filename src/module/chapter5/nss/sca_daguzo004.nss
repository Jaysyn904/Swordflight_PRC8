void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nXP=25+nSkill;
 vector vSelf=GetPosition(OBJECT_SELF);
 float fSpwnA=vSelf.x+6.0;
 float fSpwnB=vSelf.y+4.0; //10.0
 float fSpwnC=vSelf.y-4.0;  //10.0
 location lSpwnA=Location(GetArea(OBJECT_SELF),Vector(fSpwnA,fSpwnB,vSelf.z),180.0);
 location lSpwnB=Location(GetArea(OBJECT_SELF),Vector(fSpwnA,fSpwnC,vSelf.z),180.0);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 PlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,3.0);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"balor001",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"pitfiend001",lSpwnB,TRUE);
 SendMessageToPC(oPC,"You observed some interesting magic.");
 GiveXPToCreature(oPC,nXP);
}
