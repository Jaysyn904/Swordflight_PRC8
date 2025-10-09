void main()
{
 object oPC=GetFirstPC();
 int nScale=GetModuleXPScale();
 string sScale=IntToString(nScale);

 FloatingTextStringOnCreature("Module XP Scale="+sScale,oPC);
}
