void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This route is blocked by clogged-up sewage and other detritus. Lacking any compelling reason to go down it, you do not care to commence the unpleasant and time-consuming task of clawing through it."));
  }
}
