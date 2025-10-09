#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oZcloak=GetItemPossessedBy(oZar,"zarcloak001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eEnhance=EffectVisualEffect(VFX_FNF_ELECTRIC_EXPLOSION);
 int nCloak=GetLocalInt(GetModule(),"ZARCLOAK");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nDone==FALSE)
  {
   if (nCloak < 1)
    {
     IPSafeAddItemProperty(oZcloak,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,1));
     IPSafeAddItemProperty(oZcloak,ItemPropertySkillBonus(SKILL_PERFORM,15));
    }

   else
    {
     IPSafeAddItemProperty(oZcloak,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,2));
     IPSafeAddItemProperty(oZcloak,ItemPropertySkillBonus(SKILL_PERFORM,18));
    }

   SetLocalInt(GetModule(),"ZARCLOAK",nCloak+1);
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   DelayCommand(3.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eEnhance,GetLocation(oZar)));

   if (nTalk < 1)
    SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
