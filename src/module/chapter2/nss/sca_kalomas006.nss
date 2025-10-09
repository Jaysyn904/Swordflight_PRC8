#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHar=GetObjectByTag("harax001");
 object oAzg=GetObjectByTag("azghulkar001");
 object oDump=GetObjectByTag("wp_dumppt001");
 int nScale=GetModuleXPScale();
 effect eVis=EffectVisualEffect(VFX_IMP_UNSUMMON);

 AssignCommand(oAzg,ActionCastFakeSpellAtObject(SPELL_BANISHMENT,oHar));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHar);
 AssignCommand(oHar,ClearAllActions());
 FireHenchman(oPC,oHar);
 SetModuleXPScale(nScale-2);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 AssignCommand(oHar,DelayCommand(1.0,JumpToObject(oDump)));
}
