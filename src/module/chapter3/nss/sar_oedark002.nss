#include "prc_class_const"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oDoom=GetObjectByTag("doomknight101");
 object oAltarA=GetObjectByTag("pl_doomaltar001");
 object oAltarB=GetObjectByTag("pl_doomaltar002");
 effect eNegative=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_NEGATIVE,100));
 int nClass=GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
			+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
			+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
            +GetLevelByClass(CLASS_TYPE_RANGER, oPC)
            +GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
			+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC);

 if (!GetIsPC(oPC))
  return;


 SetLocalInt(OBJECT_SELF,"PCHERE",TRUE);

 if (nDone==FALSE)
  {
   SetCutsceneMode(oPC);
   DelayCommand(2.0,AssignCommand(oPC,ActionMoveToObject(oDoom,TRUE)));
   DelayCommand(2.0,AssignCommand(oPC,ActionStartConversation(oDoom)));
   DelayCommand(6.0,SetCutsceneMode(oPC,FALSE));
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oAltarA);
   SignalEvent(oAltarB,EventUserDefined(100));

   if (nClass > 0)
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("doomknight103"),"holysymbol001"),TRUE);

   else
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("doomknight103"),"toughamulet004"),TRUE);

   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
