void main()
{
 object oPC=GetLastUsedBy();
 location lSpwn=GetLocation(GetObjectByTag("wp_abaseport003"));
 object oArea=GetArea(OBJECT_SELF);
 int nState=GetLocalInt(oArea,"PUZZLESTATE");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eSpwn=EffectVisualEffect(VFX_FNF_DISPEL);

 if (nState==0 && nID==2)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==1 && nID==4)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==2 && nID==3)
  {
   PlaySound("as_cv_brickscrp1");
   SpeakString("You hear something click into place as you press this plate, giving you confidence that you have selected the correct one.");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==3 && nID==1)
  {
   PlaySound("as_cv_brickscrp2");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_abaseport001",lSpwn,TRUE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn);
   GiveXPToCreature(oPC,200);
   SpeakString("A portal materializes!");
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==4)
  {
   SpeakString("The portal has been opened. There is nothing more to do with these plates.");
  }

 else
  {
   PlaySound("as_cv_brickscrp2");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("This is not the correct plate. The puzzle has been reset now, and must be started from the beginning.");
   SetLocalInt(oArea,"PUZZLESTATE",0);
  }
}
