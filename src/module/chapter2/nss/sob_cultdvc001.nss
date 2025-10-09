void main()
{
 object oPC=GetLastUsedBy();
 object oArea=GetArea(OBJECT_SELF);
 int nState=GetLocalInt(oArea,"PUZZLESTATE");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eDispel=EffectVisualEffect(VFX_IMP_DISPEL);
 object oDeviceA=GetObjectByTag("pl_cultdevice101");
 object oDeviceB=GetObjectByTag("pl_cultdevice102");
 object oDeviceC=GetObjectByTag("pl_cultdevice103");
 object oDeviceD=GetObjectByTag("pl_cultdevice104");
 object oWallA=GetObjectByTag("pl_inviswall101");
 object oWallB=GetObjectByTag("pl_inviswall102");
 object oWallC=GetObjectByTag("pl_inviswall103");
 object oWallD=GetObjectByTag("pl_inviswall104");
 object oSparkptA=GetObjectByTag("wp_gpspark101");
 object oSparkptB=GetObjectByTag("wp_gpspark102");
 object oSparkptC=GetObjectByTag("wp_gpspark103");
 object oSparkptD=GetObjectByTag("wp_gpspark104");
 object oSparkptE=GetObjectByTag("wp_gpspark105");
 object oSparkptF=GetObjectByTag("wp_gpspark106");
 object oSparkptG=GetObjectByTag("wp_gpspark107");
 object oSparkptH=GetObjectByTag("wp_gpspark108");
 object oSparkA=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,1);
 object oSparkB=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,2);
 object oSparkC=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,3);
 object oSparkD=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,4);
 object oSparkE=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,5);
 object oSparkF=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,6);
 object oSparkG=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,7);
 object oSparkH=GetNearestObjectByTag("pl_sparkred001",OBJECT_SELF,8);

 if (nState==0 && nID==3)
  {
   SpeakString("You are able to deactivate this device without difficulty. It seems it was the correct one to choose.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE",1);
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==1 && nID==2)
  {
   SpeakString("You are able to deactivate this device without difficulty. It seems it was the correct one to choose.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE",1);
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==2 && nID==4)
  {
   SpeakString("You are able to deactivate this device without difficulty. It seems it was the correct one to choose.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE",1);
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
  }

 else if (nState==3 && nID==1)
  {
   DestroyObject(oWallA);
   DestroyObject(oWallB);
   DestroyObject(oWallC);
   DestroyObject(oWallD);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptA));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptB));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptC));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptD));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptE));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptF));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptG));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDispel,GetLocation(oSparkptH));
   DestroyObject(oSparkA,0.5);
   DestroyObject(oSparkB,0.5);
   DestroyObject(oSparkC,0.5);
   DestroyObject(oSparkD,0.5);
   DestroyObject(oSparkE,0.5);
   DestroyObject(oSparkF,0.5);
   DestroyObject(oSparkG,0.5);
   DestroyObject(oSparkH,0.5);
   SpeakString("You have deactivated all devices and removed the magical field of force entrapping Gunkruzelle.");
   GiveXPToCreature(oPC,200);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"X2_L_PLC_ACTIVATED_STATE",1);
   SetLocalInt(oArea,"PUZZLESTATE",nState+1);
   SetLocalInt(GetObjectByTag("gunkruzelle001"),"PCTALK",1);
  }

 else if (nState==4)
  {
   SpeakString("All devices have been deactivated. There is nothing more to do with them.");
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("You attempt to deactivate this device, but are unable to do so, only causing it to unleash a damaging blast. Furthermore the puzzle has been reset and must now be attempted from the beginning.");
   SetLocalInt(oArea,"PUZZLESTATE",0);

   if (GetLocalInt(oDeviceA,"X2_L_PLC_ACTIVATED_STATE")==1)
    {
     AssignCommand(oDeviceA,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
     SetLocalInt(oDeviceA,"X2_L_PLC_ACTIVATED_STATE",0);
    }

   if (GetLocalInt(oDeviceB,"X2_L_PLC_ACTIVATED_STATE")==1)
    {
     AssignCommand(oDeviceB,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
     SetLocalInt(oDeviceB,"X2_L_PLC_ACTIVATED_STATE",0);
    }

   if (GetLocalInt(oDeviceC,"X2_L_PLC_ACTIVATED_STATE")==1)
    {
     AssignCommand(oDeviceC,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
     SetLocalInt(oDeviceC,"X2_L_PLC_ACTIVATED_STATE",0);
    }

   if (GetLocalInt(oDeviceD,"X2_L_PLC_ACTIVATED_STATE")==1)
    {
     AssignCommand(oDeviceD,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
     SetLocalInt(oDeviceD,"X2_L_PLC_ACTIVATED_STATE",0);
    }
  }
}
