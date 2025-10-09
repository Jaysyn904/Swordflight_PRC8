void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 string sTag=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lJump=GetLocation(GetObjectByTag(sTag));
 int nLevel=GetHitDice(oPC);
 int nXP=2000/nLevel;
 object oZar=GetObjectByTag("zarala001");
 //object oGreeter=GetObjectByTag("cornugon101");
 //effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);

 if (nGold < nPrice)
  {
   ActionPauseConversation();
   SpeakString("Where is the gold?");
  }

 else
  {
   if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
    nPrice=nPrice/2;

   TakeGoldFromCreature(nPrice,oPC,TRUE);
   GiveXPToCreature(oPC,nXP);
   SendMessageToPC(oPC,"You have embarked on a bold exploration.");
   AssignCommand(oPC,JumpToLocation(lJump));
   DelayCommand(4.0,FloatingTextStringOnCreature("You go through the portal, and find yourself in a strange, icy land.",oPC));

   if (GetLocalInt(OBJECT_SELF,"PCTALK") < 2)
   {
    //DelayCommand(4.9,AssignCommand(oGreeter,ClearAllActions()));
    //DelayCommand(5.0,AssignCommand(oPC,ClearAllActions()));
    //DelayCommand(5.0,AssignCommand(oGreeter,ActionMoveToObject(oPC,TRUE)));
    //DelayCommand(5.0,AssignCommand(oGreeter,ActionStartConversation(oPC)));
    SetLocalInt(OBJECT_SELF,"PCTALK",2);
   }
  }
}
