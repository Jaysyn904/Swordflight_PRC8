void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 effect eSpell=ExtraordinaryEffect(EffectSpellFailure(100));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lSpwnA=GetLocation(GetObjectByTag("wp_arenaspwn001"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_arenaspwn002"));
 int nLevel=GetHitDice(oPC);

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSpell,oPC);

 if (nDone==FALSE)
  {
   if (nLevel > 29)
    CreateObject(OBJECT_TYPE_CREATURE,"golshield002",lSpwnB);

   if (nLevel > 31)
    CreateObject(OBJECT_TYPE_CREATURE,"golbone003",lSpwnA);

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
