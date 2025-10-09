void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);
 location lSpawn=GetLocation(GetObjectByTag("wp_abysschest001"));
 effect eFire=EffectDamage(3+d6(),DAMAGE_TYPE_FIRE);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,9);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oPC);
 SendMessageToPC(oPC,"As you remove the chest, the flames burn you: a side effect the denizens of the Abyss did not see fit to warn you about.");
 AdjustAlignment(oPC,ALIGNMENT_EVIL,3);
 SendMessageToPC(oPC,"By accepting their gift, You come under the influence of the Tanar'ri.");
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_rwrdchest001",lSpawn,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lSpawn);
 GiveXPToCreature(oPC,60+d10(4));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
