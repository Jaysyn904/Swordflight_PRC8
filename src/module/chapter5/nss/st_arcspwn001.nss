#include "prc_class_const"

void main()
{
 object oPC=GetEnteringObject();
 int nMage = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_BARD,oPC)			
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)			
				+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC) 
				+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC);			
			
 //int nDone=GetLocalInt(GetArea(OBJECT_SELF),"ARCSPAWN");
 int nDone=GetLocalInt(OBJECT_SELF,"ARCSPAWN");
 location lSpawn=GetLocation(GetNearestObjectByTag("wp_arcspwn001"));
 string sTag=GetLocalString(OBJECT_SELF,"MYSPAWN");
 string sContainer;
 object oChest;
 effect eVis=EffectVisualEffect(VFX_DUR_GLOW_LIGHT_GREEN);
 string sTagB=GetStringLeft(sTag,8);

 if (sTag=="pl_arctreas001")
  sContainer="bookcase.";

 else if (sTagB=="pl_treas" || sTagB=="pl_chest")
  sContainer="chest.";

 else
  sContainer="object.";

 if (GetIsPC(oPC) && nDone==FALSE && nMage >= 1)
  {
   object oChest=CreateObject(OBJECT_TYPE_PLACEABLE,sTag,lSpawn);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oChest,10.0f);
   DelayCommand(0.3,AssignCommand(oChest,SpeakString("A magical "+sContainer+"!")));
   GiveXPToCreature(oPC,40+d6()); //30+d6
   AssignCommand(oPC,SpeakString("Your familiarity with the arcane enables you to perceive a magically concealed "+sContainer));
   //SetLocalInt(GetArea(OBJECT_SELF),"ARCSPAWN",TRUE);
   SetLocalInt(OBJECT_SELF,"ARCSPAWN",TRUE);
  }
}
