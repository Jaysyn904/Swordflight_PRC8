void main()
{
 object oPC=GetEnteringObject();
 object oGobA=GetObjectByTag("goblin101");
 object oGobB=GetObjectByTag("goblin102");
 object oGobC=GetObjectByTag("goblin103");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nLevel=GetHitDice(oPC);
 int nReward=4000/nLevel;

 if (!GetIsPC(oPC))
  return;

 /*if (GetIsObjectValid(oGobA) && !GetIsDead(oGobA) && GetIsObjectValid(oGobB) && !GetIsDead(oGobB))
  {
   DelayCommand(7.0,AssignCommand(oGobA,SpeakOneLinerConversation()));
   DelayCommand(10.0,AssignCommand(oGobB,SpeakOneLinerConversation()));
  }*/

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"You have discovered a cave system likely containing dangers to the surrounding farms.");
   GiveXPToCreature(oPC,nReward);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oGobC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
