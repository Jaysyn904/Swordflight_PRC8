void main()
{
 int nXerx=GetLocalInt(GetModule(),"XERXBEGUN");

 if (nXerx < 1)
  SetLocalInt(GetModule(),"XERXBEGUN",1);
}
