#include "x0_i0_henchman"

void main()
{
 object oPC=GetFirstPC();
 location lPC=GetLocation(oPC);
 object oZar=GetObjectByTag("zarala001");
 int nScale=GetModuleXPScale()-2;
 object oMod=GetModule();
 object oArea=GetArea(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lZar=GetLocation(GetObjectByTag("wp_zarala003"));
 vector vSelf=GetPosition(OBJECT_SELF);
 float fSpwnA=vSelf.x+8.0;
 float fSpwnB=vSelf.x-8.0;
 float fSpwnC=vSelf.y+8.0;
 float fSpwnD=vSelf.y-8.0;
 float fSpwnE=vSelf.x+6.0;
 float fSpwnF=vSelf.x-6.0;
 float fSpwnG=vSelf.x+5.0;
 float fSpwnH=vSelf.x-5.0;
 location lSpwnA=Location(oArea,Vector(fSpwnA,vSelf.y,vSelf.z),270.0);
 location lSpwnB=Location(oArea,Vector(fSpwnB,vSelf.y,vSelf.z),270.0);
 location lSpwnC=Location(oArea,Vector(vSelf.x,fSpwnC,vSelf.z),270.0);
 location lSpwnD=Location(oArea,Vector(vSelf.x,fSpwnD,vSelf.z),270.0);
 location lSpwnE=Location(oArea,Vector(fSpwnE,vSelf.y,vSelf.z),270.0);
 location lSpwnF=Location(oArea,Vector(fSpwnF,vSelf.y,vSelf.z),270.0);
 location lSpwnG=Location(oArea,Vector(fSpwnG,vSelf.y,vSelf.z),270.0);
 location lSpwnH=Location(oArea,Vector(fSpwnH,vSelf.y,vSelf.z),270.0);

 ActionMoveToObject(oZar,TRUE);
 SetLocalInt(oZar,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oZar,ClearAllActions());
 FireHenchman(oPC,oZar);
 SetPlotFlag(oZar,TRUE);
 SetPlotFlag(OBJECT_SELF,TRUE);
 SetLocalInt(oMod,"ZARALA",FALSE);
 SetLocalFloat(oMod,"MAINQUEST",2.3);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lZar);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF));
 AssignCommand(oZar,JumpToLocation(lZar));
 AddJournalQuestEntry("j_zrescue",1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa004",lSpwnA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa005",lSpwnB);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lSpwnC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnD);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa002",lSpwnD);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnE);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lSpwnE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnF);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa003",lSpwnF);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnG);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lSpwnG);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnH);
 CreateObject(OBJECT_TYPE_CREATURE,"kuotoa001",lSpwnH);
 DestroyObject(OBJECT_SELF,1.0);
}
