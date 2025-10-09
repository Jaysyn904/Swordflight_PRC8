//Place a randomized sum of gold in a container (163-460)
//NW_IT_GOLD001
void main()
{
 object oSelf=OBJECT_SELF;
 int nRnd=d100(2)+d10(10)+Random(10);
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (nDone==TRUE)
  return;

 CreateItemOnObject("nw_it_gold001",oSelf,150+nRnd);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
