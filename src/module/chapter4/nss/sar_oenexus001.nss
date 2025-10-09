void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oCrystalA=GetObjectByTag("pl_elemcrystal001");
 object oCrystalB=GetObjectByTag("pl_elemcrystal002");
 object oCrystalC=GetObjectByTag("pl_elemcrystal003");
 object oCrystalD=GetObjectByTag("pl_elemcrystal004");
 object oCrystalE=GetObjectByTag("pl_elemcrystal005");
 object oChest=GetObjectByTag("pl_derrobox001");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 int nBonus=GetSkillRank(SKILL_LORE,oPC);

 if ((d20()+nBonus) > 27)
  {
   SetDescription(oCrystalA,"This crystal glows with green-tinted light from the magical energies it contains. Some Arcane runes have been carved on it, one standing for 'Protection from Acid,' one for 'Protection from Bludgeoning,' one for 'Protection from Critical Damage, and one for 'Protection from Petrification.'");
   SetDescription(oCrystalB,"This crystal glows with light tinted bluish-white from the magical energies it contains. Some Arcane runes have been carved on it, one standing for 'Protection from Electricity,' one for 'Protection from Sonic,' one for 'Protection from Positive' and one for 'Protection from Mental Attack.'");
   SetDescription(oCrystalC,"This crystal glows with light tinted red-orange from the magical energies it contains. Some Arcane runes have been carved on it, one standing for 'Protection from Fire,' one for 'Protection from Slashing,' and one for 'Protection from Draining.'");
   SetDescription(oCrystalD,"This crystal glows with blue-tinted light from the magical energies it contains. Some Arcane runes have been carved on it, one standing for 'Protection from Cold,' one for 'Protection from Piercing,' and one for 'Protection from Falls and Immobility.'");
   SetDescription(oCrystalE,"This crystal glows with purple-tinted light from the magical energies it contains. Some Arcane runes have been carved on it, one standing for 'Protection from Magic' and one for 'Protection from Death and Negation.'");
   SetLocalInt(oCrystalA,"MYXP",75);
   SetLocalInt(oCrystalB,"MYXP",75);
   SetLocalInt(oCrystalC,"MYXP",75);
   SetLocalInt(oCrystalD,"MYXP",75);
   SetLocalInt(oCrystalE,"MYXP",75);
  }

 /*if (d2()==2)
  SetLocalString(oChest,"MYITEM","firestaff001");

 else
  SetLocalString(oChest,"MYITEM","icestaff001");*/

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
