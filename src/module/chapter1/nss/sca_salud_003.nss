void main()
{
 object oPC=GetPCSpeaker();
 string sNatclass;

 if(GetLevelByClass(CLASS_TYPE_DRUID, oPC) >= 1)
    sNatclass = "druid";

 else if (GetLevelByClass(CLASS_TYPE_RANGER, oPC) >= 1)
    sNatclass = "ranger";

  SetCustomToken(66101, sNatclass);

  AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,1);
}
