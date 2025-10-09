#include "prc_class_const"

float GetHPPercent(object oCritter)
 {
  float fMax=IntToFloat(GetMaxHitPoints(oCritter));
  float fCurrent=IntToFloat(GetCurrentHitPoints(oCritter));
  float fPercent=fCurrent/fMax;

  return fPercent;
 }

void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nAsc=GetAssociateType(oPC);
 effect eVisA=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDrn=SupernaturalEffect(EffectNegativeLevel(1));
 int nHP=GetCurrentHitPoints(oPC);
 int nHit=(nHP/2)-1;
 effect eZapA=EffectDamage(nHit,DAMAGE_TYPE_NEGATIVE);
 effect eZapB=EffectDamage(nHit);
 location lSpwnA=GetLocation(GetObjectByTag("wp_shadow003"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_shadow004"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_shadow005"));
 effect eVisB=EffectVisualEffect(VFX_IMP_HOLY_AID);
 float fShd=IntToFloat(GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC) 
						+GetLevelByClass(CLASS_TYPE_SHADOW_ADEPT,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWSMITH,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER,oPC)
						+GetLevelByClass(CLASS_TYPE_UMBRAL_DISCIPLE,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
						+GetLevelByClass(CLASS_TYPE_CHILD_OF_NIGHT,oPC)
						+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHADOW,oPC)
						+GetLevelByClass(CLASS_TYPE_NOCTUMANCER,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWBLADE,oPC)
						+GetLevelByClass(CLASS_TYPE_SHADOWMIND,oPC)
						+GetLevelByClass(CLASS_TYPE_CRINTI_SHADOW_MARAUDER,oPC));

 float fAsn=IntToFloat(GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC));
 float fDark=(fShd*1.5)+fAsn;
 int nDark=FloatToInt(fDark);
 int nXP=1000+(nDark*50);
 object oShadA;
 object oShadB;
 object oShadC;
 effect eTrue=EffectTrueSeeing();

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="shadowrod101")  //001") && GetStolenFlag(oItem)==TRUE)
  {
   DestroyObject(oItem);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDrn,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapA,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapB,oPC);
   oShadA=CreateObject(OBJECT_TYPE_CREATURE,"shadow005",lSpwnA,TRUE);
   oShadB=CreateObject(OBJECT_TYPE_CREATURE,"shadow005",lSpwnB,TRUE);
   oShadC=CreateObject(OBJECT_TYPE_CREATURE,"shadow006",lSpwnC,TRUE);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eTrue,oShadA);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eTrue,oShadB);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eTrue,oShadC);
   FloatingTextStringOnCreature("When you take the rod, it explodes in a burst of negative and magical energy, and hostile shadow creatures form out of the darkness nearby.",oPC);
  }

 if (nDist==INVENTORY_DISTURB_TYPE_ADDED && sTag=="sathrasorb001")
  {
   DestroyObject(oItem);
   SetLocalInt(GetModule(),"SHADOWBOOST",1);
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
   SendMessageToPC(oPC,"When you place the orb on the statue, it locks in place and lights up. At the same time, you are filled with knowledge and power, deepening your connection with shadow-related magic.");
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_sathrasorb",3,oPC);
  }
}
