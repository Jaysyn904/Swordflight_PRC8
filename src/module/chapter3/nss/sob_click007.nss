void main()
{
 object oPC=GetClickingObject();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (!GetIsPC(oPC))
  return;

 if (fQuest < 1.2)
  {
   FloatingTextStringOnCreature("You should speak to Norab before proceeding further.",oPC);
  }

 else if (GetIsPC(oPC))
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
