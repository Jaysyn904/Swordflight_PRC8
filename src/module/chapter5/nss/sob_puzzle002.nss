void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oArea=GetArea(OBJECT_SELF);
 int nStateA=GetLocalInt(OBJECT_SELF,"PUZZLESTATE");
 int nStateB=GetLocalInt(oArea,"PUZZLESTATE");
 string sSelf=GetTag(OBJECT_SELF);
 int nID=StringToInt(GetStringRight(sSelf,1));
 location lSelf=GetLocation(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);
 object oDoor=GetObjectByTag("dr_dragons058");
 effect eDamage=EffectDamage(d6(2)+6,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 int nQuest=GetLocalInt(GetModule(),"DRAGONQUEST");

 if (nStateB==5)
  SpeakString("The door has been opened. There is no reason to do anything else with this statue.");

 else if (nStateA==2)
  SpeakString("This statue has been fully activated. There is no need to do anything more to it.");

 else if (nID==1 && nStateA < 1 && nStateB==4 && nSpell==SPELL_RAY_OF_ENFEEBLEMENT)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkred001",lSelf,TRUE,"pl_drgspuzzle101");
   SpeakString("This spell causes glowing lights to burst out of the statue. Clearly it has activated some sort of magic.");
  }

 else if (nID==1 && nStateA==1 && nStateB==4 && nSpell==SPELL_FIREBALL)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",2);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DestroyObject(GetNearestObjectByTag("pl_drgspuzzle101"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSelf,TRUE);
   SpeakString("The glowing lights around the statue change color, as its activation is completed.");
   SetLocalInt(oArea,"PUZZLESTATE",5);
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_KNOCK),oDoor));
   AddJournalQuestEntry("j_candlekeep",7,oPC);
   SetLocalFloat(GetModule(),"MAINQUEST",2.2);
   SpeakString("You have unlocked this door!");
   GiveXPToCreature(oPC,300);

   if (nQuest==4)
    AddJournalQuestEntry("j_tkeepB",2,oPC);
  }

 else if (nID==2 && nStateA < 1 && nStateB==3 && nSpell==SPELL_HOLD_MONSTER)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkred001",lSelf,TRUE,"pl_drgspuzzle102");
   SpeakString("This spell causes glowing lights to burst out of the statue. Clearly it has activated some sort of magic.");
  }

 else if (nID==2 && nStateA==1 && nStateB==3 && nSpell==SPELL_CONE_OF_COLD)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",2);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DestroyObject(GetNearestObjectByTag("pl_drgspuzzle102"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSelf,TRUE);
   SpeakString("The glowing lights around the statue change color, as its activation is completed.");
   SetLocalInt(oArea,"PUZZLESTATE",4);
  }

 else if (nID==3 && nStateA < 1 && nStateB==2 && nSpell==SPELL_CONFUSION)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkred001",lSelf,TRUE,"pl_drgspuzzle103");
   SpeakString("This spell causes glowing lights to burst out of the statue. Clearly it has activated some sort of magic.");
  }

 else if (nID==3 && nStateA==1 && nStateB==2 && nSpell==SPELL_LIGHTNING_BOLT)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",2);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DestroyObject(GetNearestObjectByTag("pl_drgspuzzle103"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSelf,TRUE);
   SpeakString("The glowing lights around the statue change color, as its activation is completed.");
   SetLocalInt(oArea,"PUZZLESTATE",3);
  }

 else if (nID==4 && nStateA < 1 && nStateB==1 && nSpell==SPELL_SLOW)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkred001",lSelf,TRUE,"pl_drgspuzzle104");
   SpeakString("This spell causes glowing lights to burst out of the statue. Clearly it has activated some sort of magic.");
  }

 else if (nID==4 && nStateA==1 && nStateB==1 && nSpell==SPELL_MESTILS_ACID_BREATH)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",2);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DestroyObject(GetNearestObjectByTag("pl_drgspuzzle104"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSelf,TRUE);
   SpeakString("The glowing lights around the statue change color, as its activation is completed.");
   SetLocalInt(oArea,"PUZZLESTATE",2);
  }

 else if (nID==5 && nStateA < 1 && nStateB < 1 && nSpell==SPELL_BURNING_HANDS)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkred001",lSelf,TRUE,"pl_drgspuzzle105");
   SpeakString("This spell causes glowing lights to burst out of the statue. Clearly it has activated some sort of magic.");
  }

 else if (nID==5 && nStateA==1 && nStateB < 1 && nSpell==SPELL_SLEEP)
  {
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",2);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DestroyObject(GetNearestObjectByTag("pl_drgspuzzle105"));
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSelf,TRUE);
   SpeakString("The glowing lights around the statue change color, as its activation is completed.");
   SetLocalInt(oArea,"PUZZLESTATE",1);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("The statue blasts you with magical force. Apparently the spell you cast on it was not the correct one, or cast in the wrong order.");
  }
}
