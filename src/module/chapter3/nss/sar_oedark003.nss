void main()
{
 int nHere=GetLocalInt(OBJECT_SELF,"PCHERE");
 int nAltar=GetLocalInt(GetObjectByTag("pl_doomaltar002"),"INACTIVE");
 effect eNeg=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark005","ss_dark006","****"));
 int nRnd=Random(45)+1;
 string sRnd=IntToString(nRnd);

 object oNegcloud=GetObjectByTag("wp_negcloud"+sRnd);
 location lNeg=GetLocation(oNegcloud);
 string sCheck="ACTIVE"+sRnd;
 int nCheck=GetLocalInt(OBJECT_SELF,sCheck);

 if (nHere==FALSE)
  return;

 if (nAltar==TRUE)
  return;

 if (nCheck==FALSE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eNeg,lNeg,52.0); //45.0
   SetLocalInt(OBJECT_SELF,sCheck,TRUE);
   DelayCommand(52.0,DeleteLocalInt(OBJECT_SELF,sCheck)); //45.0
  }
}
