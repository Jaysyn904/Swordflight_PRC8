void main()
{
 object oPC=GetLastOpenedBy();
 object oNarum=GetNearestObjectByTag("narum001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==FALSE)
  {
   DelayCommand(1.5,AssignCommand(oNarum,ActionPlayAnimation(ANIMATION_FIREFORGET_STEAL)));
   DelayCommand(1.5,FloatingTextStringOnCreature("You see the servant in front of you pocketing some valuables. Perhaps you should speak to him about this.", oPC));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   SetPlotFlag(OBJECT_SELF,FALSE);
  }
}
