//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oHuntA=GetObjectByTag("hunter001");
 object oHuntB=GetObjectByTag("hunter002");
 object oHuntC=GetObjectByTag("hunter003");
 effect ePenA=EffectACDecrease(1);
 effect ePenB=EffectAttackDecrease(1);
 effect ePenC=EffectSavingThrowDecrease(SAVING_THROW_ALL,1);

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenA,oHuntA,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenB,oHuntA,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenC,oHuntA,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenA,oHuntB,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenB,oHuntB,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenC,oHuntB,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenA,oHuntC,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenB,oHuntC,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenC,oHuntC,45.0);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK);
}
