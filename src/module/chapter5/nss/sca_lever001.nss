#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	object oZapA = GetObjectByTag("prisoner101");
	object oZapB = GetObjectByTag("prisoner102");
	object oZapC = GetObjectByTag("prisoner103");
	object oZapD = GetObjectByTag("prisoner104");
	object oLvrA = GetObjectByTag("pl_clrquest001");
	
	effect eVisA = EffectVisualEffect(VFX_IMP_HARM);
	effect eVisB = EffectVisualEffect(VFX_IMP_HOLY_AID);
	effect eKill = SupernaturalEffect(EffectDeath());
	
	int nAlign = GetAlignmentGoodEvil(oPC);
	
	int nClr = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)	
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC);
	
	int nBlk = GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)	
				+GetLevelByClass(CLASS_TYPE_DIABOLIST,oPC)
				+GetLevelByClass(CLASS_TYPE_UR_PRIEST,oPC)
				+GetLevelByClass(CLASS_TYPE_OCULAR,oPC)
				+GetLevelByClass(CLASS_TYPE_JUDICATOR,oPC)
				+GetLevelByClass(CLASS_TYPE_NIGHTSHADE,oPC)
				+GetLevelByClass(CLASS_TYPE_DISC_BAALZEBUL,oPC)
				+GetLevelByClass(CLASS_TYPE_DISPATER,oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS,oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS,oPC)
				+GetLevelByClass(CLASS_TYPE_THRALL_OF_GRAZZT_A,oPC)
				+GetLevelByClass(CLASS_TYPE_NECROCARNATE,oPC)
				+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER,oPC)
				+GetLevelByClass(CLASS_TYPE_DISCIPLE_OF_MEPH,oPC)
				+GetLevelByClass(CLASS_TYPE_SOUL_EATER,oPC)
				+GetLevelByClass(CLASS_TYPE_DISCIPLE_OF_ASMODEUS,oPC)
				+GetLevelByClass(CLASS_TYPE_TALON_OF_TIAMAT,oPC);


	int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC)-4;
	
	int nDrd = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);

	if (nRng < 0)
	nRng = 0;

	int nXP = ((nClr*20)+(nBlk*30)+(nDrd*10)+(nRng*5)+100)*4;


	ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

	if (nAlign == ALIGNMENT_GOOD)
	AdjustAlignment(oPC,ALIGNMENT_EVIL,9);

	else if (nAlign == ALIGNMENT_NEUTRAL)
	AdjustAlignment(oPC,ALIGNMENT_EVIL,7);

	else
	AdjustAlignment(oPC,ALIGNMENT_EVIL,5);

	SetPlotFlag(oZapA,FALSE);
	SetPlotFlag(oZapB,FALSE);
	SetPlotFlag(oZapC,FALSE);
	SetPlotFlag(oZapD,FALSE);
	
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oZapA);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oZapB);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oZapC);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oZapD);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oZapA);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oZapB);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oZapC);
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oZapD);
	
	GiveXPToCreature(oPC,nXP);
	
	ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
	AssignCommand(oPC,PlayAnimation(ANIMATION_FIREFORGET_VICTORY1));
	AssignCommand(oPC,SpeakString("Bwahahaha!"));
	SendMessageToPC(oPC,"You have used dark magic to drain the life from the prisoners, making yourself more powerful.");
	ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
	SetLocalInt(OBJECT_SELF,"PCTALK",2);
	SetLocalInt(oLvrA,"PCTALK",2);

}