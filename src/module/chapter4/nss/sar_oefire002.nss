#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");
 location lPillarA=GetLocation(GetObjectByTag("pl_portpillar102"));
 location lPillarB=GetLocation(GetObjectByTag("pl_portpillar103"));
 location lPillarC=GetLocation(GetObjectByTag("pl_portpillar104"));
 effect eFog=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003"));

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 DelayCommand(5.0,ExecuteScript("s_fire001",oSelf));

 if (nDone==FALSE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lPillarA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lPillarB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eFog,lPillarC);
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_LAVA,fSet);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
