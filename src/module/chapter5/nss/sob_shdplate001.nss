//47263815
void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetObjectByTag("dr_shadow004");
 int nXP=GetLocalInt(oDoor,"MYXP");
 object oArea=GetArea(OBJECT_SELF);
 int nState=GetLocalInt(oArea,"PUZZLESTATE");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eDamage=EffectDamage(d6(3)+9,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nState==0 && nID==4)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==1 && nID==7)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==2 && nID==2)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==3 && nID==6)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==4 && nID==3)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==5 && nID==8)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==6 && nID==1)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==7 && nID==5)
  {
   PlaySound("as_cv_brickscrp2");
   GiveXPToCreature(oPC,nXP);
   SpeakString("The door unlocks!");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
   SetLocked(oDoor,FALSE);
   DelayCommand(0.75,PlaySound("gui_picklockopen"));
   DelayCommand(0.75,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   //AddJournalQuestEntry("j_tguild",2,oPC);
  }

 else if (nState==8)
  {
   SpeakString("The door has been opened. There is nothing more to do with these plates.");
  }

 else
  {
   PlaySound("as_cv_brickscrp2");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("This is not the correct plate. The puzzle has been reset now, and must be started from the beginning.");
   SetLocalInt(oArea,"PUZZLESTATE",0);

   if (nXP > 50)
    SetLocalInt(oDoor,"MYXP",nXP-25);
  }
}
