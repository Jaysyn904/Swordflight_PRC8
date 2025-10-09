void main()
{
 object oPC=GetEnteringObject();
 object oHar=GetObjectByTag("hargob001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC)&& nDone==FALSE)
  {
   AssignCommand(oHar,ActionSpeakString("Augh! Enemies! Me Surrender! No kill! No Kill!"));
   AssignCommand(oHar,ActionPlayAnimation(ANIMATION_LOOPING_TALK_PLEADING,1.0,5.0));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
