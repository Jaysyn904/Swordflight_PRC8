void main()
{
 object oPC=GetPCSpeaker();
 effect ePoison=EffectPoison(POISON_SASSONE_LEAF_RESIDUE);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oPC);
 GiveXPToCreature(oPC,18);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
