/*Special Strength Check
Player receives a penalty on the check for every 20 lbs. of weight he is carrying.
*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWeight=GetWeight(oPC);
 int nPen=nWeight/200;
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC);

 if (d4()+nMod >= 8+nPen) //4
  return TRUE;

 return FALSE;
}
