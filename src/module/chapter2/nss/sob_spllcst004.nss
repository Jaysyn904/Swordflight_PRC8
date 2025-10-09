//#include "x2_inc_itemprop"
void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oGreen=GetItemPossessedBy(oSelf,"zatgem001"); //Zataroth's Green Gem
 object oBlue=GetItemPossessedBy(oSelf,"zatgem002"); //Zataroth's Blue Gem
 object oWhite=GetItemPossessedBy(oSelf,"zatgem003"); //Zataroth's White Gem
 object oRed=GetItemPossessedBy(oSelf,"zatgem004"); //Zataroth's Red Gem
 object oRainbow=GetItemPossessedBy(oSelf,"zatgem005"); //Zataroth's Rainbow Gem
 object oRing=GetItemPossessedBy(oSelf,"arcring001"); //Arcanist's Ring
 effect eSpellA=EffectVisualEffect(VFX_FNF_SOUND_BURST);
 effect eSpellB=EffectVisualEffect(VFX_FNF_IMPLOSION);
 effect eSpellC=EffectVisualEffect(VFX_FNF_TIME_STOP);
 location lSelf=GetLocation(oSelf);
 int nXP=0;

 if (GetIsPC(oPC))
  {
   nXP=100;
  }

 if (nDone==TRUE)
  {
   SpeakString("The ring has been configured already and further spells will have no further effect.");
  }

 else if (nSpell==SPELL_CHARM_PERSON && GetIsObjectValid(oRing) && !GetIsObjectValid(oGreen) && GetIsObjectValid(oBlue)
           && !GetIsObjectValid(oWhite) && !GetIsObjectValid(oRed) && GetIsObjectValid(oRainbow))
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_BARD,1),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_BARD,2),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_BARD,3),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyLimitUseByClass(IP_CONST_CLASS_BARD),oRing);
   DestroyObject(oBlue);
   DestroyObject(oRainbow);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpellA,lSelf);
   SetName(oRing,"Bard's Ring");
   SpeakString("The ring has been configured for a bard.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }

 else if (nSpell==SPELL_MAGIC_MISSILE && GetIsObjectValid(oRing) && !GetIsObjectValid(oGreen) && !GetIsObjectValid(oBlue)
           && GetIsObjectValid(oWhite) && GetIsObjectValid(oRed) && !GetIsObjectValid(oRainbow))
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,1),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,2),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,3),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyLimitUseByClass(IP_CONST_CLASS_SORCERER),oRing);
   DestroyObject(oRed);
   DestroyObject(oWhite);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpellB,lSelf);
   SetName(oRing,"Sorcerer's Ring");
   SpeakString("The ring has been configured for a sorcerer.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }

 else if (nSpell==SPELL_ENDURE_ELEMENTS && GetIsObjectValid(oRing) && GetIsObjectValid(oGreen) && !GetIsObjectValid(oBlue)
           && !GetIsObjectValid(oWhite) && !GetIsObjectValid(oRed) && GetIsObjectValid(oRainbow))
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_WIZARD,1),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_WIZARD,2),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_WIZARD,3),oRing);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyLimitUseByClass(IP_CONST_CLASS_WIZARD),oRing);
   DestroyObject(oRainbow);
   DestroyObject(oGreen);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpellC,lSelf);
   SetName(oRing,"Wizard's Ring");
   SpeakString("The ring has been configured for a wizard.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }

 else
  {
   SpeakString("This does nothing. You should try a different spell or a different set of components.");
  }
}
