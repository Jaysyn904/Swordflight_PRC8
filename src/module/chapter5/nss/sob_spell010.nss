void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;
 object oDoor=GetObjectByTag("dr_slimelab003");
 location lDoor=GetLocation(oDoor);
 int nCount=GetLocalInt(OBJECT_SELF,"SPELLCOUNT");
 effect eVisA=EffectVisualEffect(VFX_FNF_DISPEL);
 effect eDamage=EffectDamage(d6(3)+6,DAMAGE_TYPE_MAGICAL);
 effect eVisB=EffectVisualEffect(VFX_IMP_MIRV);

 if (GetIsPC(oPC))
  {
   nXP=75;
  }

 if (nCount > 1)
  {
   SpeakString("With the forcefield brought down, further spells cast on the crystal appear to have no effect.");
  }

 if (nSpell==SPELL_LIGHT && nCount==1)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lDoor);
   DestroyObject(oDoor,0.25);
   SpeakString("The forcefield has been brought down.");
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
   SetLocalInt(OBJECT_SELF,"SPELLCOUNT",2);
  }

 else if (nSpell==SPELL_RESISTANCE && nCount < 1)
  {
   SpeakString("You sense a shift in the arcane energies associated with the crystal. It is now primed to bring down the forcefield if the next spell cast is correct.");
   SetLocalInt(OBJECT_SELF,"SPELLCOUNT",1);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("Apparently casting the wrong spell on this crystal can cause it to release blasts of damaging magic.");
  }
}
