void main()
{
 string sDigitA=IntToString(GetLocalInt(OBJECT_SELF,"DIGITA"));
 string sDigitB=IntToString(GetLocalInt(OBJECT_SELF,"DIGITB"));
 string sDigitC=IntToString(9);
 string sToken=sDigitA+sDigitB+sDigitC;

 SetLocalInt(OBJECT_SELF,"DIGITC",9);
 SetLocalString(OBJECT_SELF,"TRANSPORTSET",sToken);
 SetCustomToken(203,sToken);
}
