#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oGolA=GetObjectByTag("gnomegol101");
 object oGolB=GetObjectByTag("gnomegol102");
 location lSpwnA=GetLocation(GetObjectByTag("wp_glabsmn001"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_glabsmn002"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_glabsmn003"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 object oDoor=GetObjectByTag("dr_glab015");
 object oTrig=GetObjectByTag("tg_gnomespk001");

 SetLocked(oDoor,FALSE);
 SetPlotFlag(OBJECT_SELF,FALSE);
 DeleteLocalString(oTrig,"MYSPEAKER");
 SetIsTemporaryEnemy(oPC);
 ActionCastSpellAtObject(SPELL_MAGE_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
 ActionCastSpellAtObject(SPELL_DEATH_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
 ActionCastSpellAtObject(SPELL_DISPLACEMENT,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
 ActionCastSpellAtObject(SPELL_ELEMENTAL_SHIELD,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
 DelayCommand(0.5,DetermineCombatRound());
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED",TALKVOLUME_SILENT_TALK));
 SetPlotFlag(oGolA,FALSE);
 SetIsTemporaryEnemy(oPC,oGolA);
 AssignCommand(oGolA,DetermineCombatRound());
 SetPlotFlag(oGolB,FALSE);
 SetIsTemporaryEnemy(oPC,oGolB);
 AssignCommand(oGolB,DetermineCombatRound());
 CreateObject(OBJECT_TYPE_CREATURE,"elemearth004",lSpwnA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze002",lSpwnB);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"elemfire003",lSpwnC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
}
