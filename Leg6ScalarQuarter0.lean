/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg6ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg6ScalarQuarter0
open Set Leg6 Leg6ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(7838535995749071/137438953472 : ℚ), (-41978082068493763/274877906944 : ℚ), (2394452330095999/137438953472 : ℚ)], ![⟨(-57441392151/1099511627776 : ℚ), (28720696115/549755813888 : ℚ)⟩, ⟨(-536714889127/1099511627776 : ℚ), (268357444555/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(13765266247122779/274877906944 : ℚ), (-43220807644972051/274877906944 : ℚ), (20597374909173947/549755813888 : ℚ)], ![⟨(-898873429/17179869184 : ℚ), (57527899535/1099511627776 : ℚ)⟩, ⟨(-537275274199/1099511627776 : ℚ), (268637637091/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(48341994234526517/1099511627776 : ℚ), (-91106079217292867/549755813888 : ℚ), (8595812247455625/137438953472 : ℚ)], ![⟨(-14412513391/274877906944 : ℚ), (57650053643/1099511627776 : ℚ)⟩, ⟨(-33626930199/68719476736 : ℚ), (538030883167/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(334225958108353/8589934592 : ℚ), (-194853967393026443/1099511627776 : ℚ), (102800234144208067/1099511627776 : ℚ)], ![⟨(-28916909369/549755813888 : ℚ), (57833818817/1099511627776 : ℚ)⟩, ⟨(-134781302225/274877906944 : ℚ), (539125208883/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(9510870646206241/274877906944 : ℚ), (-6567235897364125/34359738368 : ℚ), (144056584171713775/1099511627776 : ℚ)], ![⟨(-14527562171/274877906944 : ℚ), (58110248763/1099511627776 : ℚ)⟩, ⟨(-270360197895/549755813888 : ℚ), (270360197887/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(33920730069969809/1099511627776 : ℚ), (-227700405806636191/1099511627776 : ℚ), (24124754453414425/137438953472 : ℚ)], ![⟨(-58525317281/1099511627776 : ℚ), (3657832335/68719476736 : ℚ)⟩, ⟨(-271531151177/549755813888 : ℚ), (271531151169/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(7569768208288341/274877906944 : ℚ), (-123616306955277657/549755813888 : ℚ), (124806972445255183/549755813888 : ℚ)], ![⟨(-29578671527/549755813888 : ℚ), (59157343133/1099511627776 : ℚ)⟩, ⟨(-546585780139/1099511627776 : ℚ), (546585780123/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(27032660337659679/1099511627776 : ℚ), (-67127735160044729/274877906944 : ℚ), (313194086659759195/1099511627776 : ℚ)], ![⟨(-60110515967/1099511627776 : ℚ), (30055258023/549755813888 : ℚ)⟩, ⟨(-551847465715/1099511627776 : ℚ), (551847465699/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(24127141353389307/1099511627776 : ℚ), (-36403939460143029/137438953472 : ℚ), (382056389228746751/1099511627776 : ℚ)], ![⟨(-30767386231/549755813888 : ℚ), (61534772541/1099511627776 : ℚ)⟩, ⟨(-279820021453/549755813888 : ℚ), (279820021445/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(2691183734569287/137438953472 : ℚ), (-39367732407674461/137438953472 : ℚ), (56658241421445795/137438953472 : ℚ)], ![⟨(-63642067413/1099511627776 : ℚ), (15910516873/274877906944 : ℚ)⟩, ⟨(-142767094887/274877906944 : ℚ), (142767094883/274877906944 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(9610531731854533/549755813888 : ℚ), (-169494599024821669/549755813888 : ℚ), (522444923603519135/1099511627776 : ℚ)], ![⟨(-16680609459/274877906944 : ℚ), (66722437915/1099511627776 : ℚ)⟩, ⟨(-293806987695/549755813888 : ℚ), (293806987687/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(17192915514887431/1099511627776 : ℚ), (-22492029415848611/68719476736 : ℚ), (583870882807269321/1099511627776 : ℚ)], ![⟨(-71152401251/1099511627776 : ℚ), (35576200665/549755813888 : ℚ)⟩, ⟨(-152785990375/274877906944 : ℚ), (152785990371/274877906944 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(7720977110050113/549755813888 : ℚ), (-371709489229775237/1099511627776 : ℚ), (631164249446032579/1099511627776 : ℚ)], ![⟨(-77379172017/1099511627776 : ℚ), (77379172097/1099511627776 : ℚ)⟩, ⟨(-80472200929/137438953472 : ℚ), (80472200927/137438953472 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(1746040315359315/137438953472 : ℚ), (-193246424853974487/549755813888 : ℚ), (658874921657225975/1099511627776 : ℚ)], ![⟨(-85854361601/1099511627776 : ℚ), (85854361681/1099511627776 : ℚ)⟩, ⟨(-687487647067/1099511627776 : ℚ), (687487647051/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(12773451418820269/1099511627776 : ℚ), (-404579298648673075/1099511627776 : ℚ), (83123515972554323/137438953472 : ℚ)], ![⟨(-48444350745/549755813888 : ℚ), (48444350785/549755813888 : ℚ)⟩, ⟨(-371667384535/549755813888 : ℚ), (371667384527/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(5929436557804069/549755813888 : ℚ), (-106523329062883549/274877906944 : ℚ), (40849701444130257/68719476736 : ℚ)], ![⟨(-110427488405/1099511627776 : ℚ), (110427488485/1099511627776 : ℚ)⟩, ⟨(-810412530593/1099511627776 : ℚ), (810412530577/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(11225712292070469/1099511627776 : ℚ), (-220439656851399123/549755813888 : ℚ), (317965935076657319/549755813888 : ℚ)], ![⟨(-15728123647/137438953472 : ℚ), (125824989255/1099511627776 : ℚ)⟩, ⟨(-27655092075/34359738368 : ℚ), (55310184149/68719476736 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(10874743570568893/1099511627776 : ℚ), (-445738042734635935/1099511627776 : ℚ), (627736551588511945/1099511627776 : ℚ)], ![⟨(-70920106127/549755813888 : ℚ), (141840212333/1099511627776 : ℚ)⟩, ⟨(-960698743507/1099511627776 : ℚ), (960698743491/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(5403425370915547/549755813888 : ℚ), (-223972269648318953/549755813888 : ℚ), (321385594666214703/549755813888 : ℚ)], ![⟨(-78763411579/549755813888 : ℚ), (157526823237/1099511627776 : ℚ)⟩, ⟨(-1032436491417/1099511627776 : ℚ), (1032436491401/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(11023695614555341/1099511627776 : ℚ), (-112175657670409991/274877906944 : ℚ), (685827359954229403/1099511627776 : ℚ)], ![⟨(-173580502107/1099511627776 : ℚ), (86790251093/549755813888 : ℚ)⟩, ⟨(-275902619699/274877906944 : ℚ), (1103610478779/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(11528407885304375/1099511627776 : ℚ), (-224709031692127139/549755813888 : ℚ), (375059048909503619/549755813888 : ℚ)], ![⟨(-11880107419/68719476736 : ℚ), (95040859391/549755813888 : ℚ)⟩, ⟨(-146869068203/137438953472 : ℚ), (1174952545607/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(3081532540899907/274877906944 : ℚ), (-441606803626805425/1099511627776 : ℚ), (205239696185833565/274877906944 : ℚ)], ![⟨(-207929530757/1099511627776 : ℚ), (207929530835/1099511627776 : ℚ)⟩, ⟨(-625337023363/549755813888 : ℚ), (625337023355/549755813888 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(13424277232678847/1099511627776 : ℚ), (-11966169874395707/34359738368 : ℚ), (441381822995666633/549755813888 : ℚ)], ![⟨(-225150482015/1099511627776 : ℚ), (225150482093/1099511627776 : ℚ)⟩, ⟨(-661419694501/549755813888 : ℚ), (661419694493/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(7416192163725841/549755813888 : ℚ), (-86358737875682065/274877906944 : ℚ), (924695214109486497/1099511627776 : ℚ)], ![⟨(-15019412981/68719476736 : ℚ), (240310607775/1099511627776 : ℚ)⟩, ⟨(-1385920363693/1099511627776 : ℚ), (692960181839/549755813888 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(8280709922169729/549755813888 : ℚ), (-160490177712313273/549755813888 : ℚ), (471310842270014731/549755813888 : ℚ)], ![⟨(-252748000141/1099511627776 : ℚ), (63187000055/274877906944 : ℚ)⟩, ⟨(-718751412709/549755813888 : ℚ), (1437502825403/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(18622419658283795/1099511627776 : ℚ), (-152584344049711771/549755813888 : ℚ), (905177275998017473/1099511627776 : ℚ)], ![⟨(-131218378245/549755813888 : ℚ), (262436756569/1099511627776 : ℚ)⟩, ⟨(-1477671055313/1099511627776 : ℚ), (1477671055299/1099511627776 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(10512131506711735/549755813888 : ℚ), (-295457512538202863/1099511627776 : ℚ), (205821009085811851/274877906944 : ℚ)], ![⟨(-269720271123/1099511627776 : ℚ), (269720271203/1099511627776 : ℚ)⟩, ⟨(-376980344427/274877906944 : ℚ), (753960688847/549755813888 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(742823873234245/34359738368 : ℚ), (-72570773566769193/274877906944 : ℚ), (23110766170252875/34359738368 : ℚ)], ![⟨(-275076702233/1099511627776 : ℚ), (275076702313/1099511627776 : ℚ)⟩, ⟨(-191280264765/137438953472 : ℚ), (1530242118105/1099511627776 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(26854025236835863/1099511627776 : ℚ), (-288635040014166047/1099511627776 : ℚ), (636699673334119253/1099511627776 : ℚ)], ![⟨(-69743669031/274877906944 : ℚ), (69743669051/274877906944 : ℚ)⟩, ⟨(-1546557261619/1099511627776 : ℚ), (1546557261605/1099511627776 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(30252247608201853/1099511627776 : ℚ), (-289831163997843635/1099511627776 : ℚ), (267193115729036765/549755813888 : ℚ)], ![⟨(-70452213185/274877906944 : ℚ), (70452213205/274877906944 : ℚ)⟩, ⟨(-48702551955/34359738368 : ℚ), (779240831273/549755813888 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(33917992144511145/1099511627776 : ℚ), (-293398014719149557/1099511627776 : ℚ), (439106081302931011/1099511627776 : ℚ)], ![⟨(-141942491535/549755813888 : ℚ), (141942491575/549755813888 : ℚ)⟩, ⟨(-391816823329/274877906944 : ℚ), (783633646651/549755813888 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(18885689457882997/549755813888 : ℚ), (-299022467656117771/1099511627776 : ℚ), (350825472311971051/1099511627776 : ℚ)], ![⟨(-285428972827/1099511627776 : ℚ), (285428972907/1099511627776 : ℚ)⟩, ⟨(-98365119075/68719476736 : ℚ), (1573841905185/1099511627776 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(41691185838942031/1099511627776 : ℚ), (-306571580022488303/1099511627776 : ℚ), (134613452051453943/549755813888 : ℚ)], ![⟨(-286606440971/1099511627776 : ℚ), (286606441051/1099511627776 : ℚ)⟩, ⟨(-197361088203/137438953472 : ℚ), (1578888705609/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(45509295098216011/1099511627776 : ℚ), (-79049881510329831/274877906944 : ℚ), (193796388863948865/1099511627776 : ℚ)], ![⟨(-143771405801/549755813888 : ℚ), (143771405841/549755813888 : ℚ)⟩, ⟨(-197866162783/137438953472 : ℚ), (1582929302249/1099511627776 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(12253026794029495/274877906944 : ℚ), (-164286970242092157/549755813888 : ℚ), (61937996857832265/549755813888 : ℚ)], ![⟨(-144219467885/549755813888 : ℚ), (144219467925/549755813888 : ℚ)⟩, ⟨(-793411464013/549755813888 : ℚ), (396705732003/274877906944 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(51953545044376847/1099511627776 : ℚ), (-43156141879754897/137438953472 : ℚ), (58669238459036435/1099511627776 : ℚ)], ![⟨(-289344242285/1099511627776 : ℚ), (289344242365/1099511627776 : ℚ)⟩, ⟨(-1590783943619/1099511627776 : ℚ), (1590783943605/1099511627776 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(13520685230157815/274877906944 : ℚ), (-23073275734201231/68719476736 : ℚ), (-350308549709917/137438953472 : ℚ)], ![⟨(-290312549947/1099511627776 : ℚ), (290312550027/1099511627776 : ℚ)⟩, ⟨(-1595050227861/1099511627776 : ℚ), (199381278481/137438953472 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(27592376896589517/549755813888 : ℚ), (-101307982790214065/274877906944 : ℚ), (-30894458092020623/549755813888 : ℚ)], ![⟨(-145709352559/549755813888 : ℚ), (291418705197/1099511627776 : ℚ)⟩, ⟨(-399982706067/274877906944 : ℚ), (1599930824255/1099511627776 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(27562743955314871/549755813888 : ℚ), (-230357232466164315/549755813888 : ℚ), (-119942653293394407/1099511627776 : ℚ)], ![⟨(-292749348515/1099511627776 : ℚ), (146374674297/549755813888 : ℚ)⟩, ⟨(-802935028879/549755813888 : ℚ), (1605870057745/1099511627776 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(53886122674032555/1099511627776 : ℚ), (-545717507528522013/1099511627776 : ℚ), (-44874753450480053/274877906944 : ℚ)], ![⟨(-294451994987/1099511627776 : ℚ), (147225997533/549755813888 : ℚ)⟩, ⟨(-1613512075731/1099511627776 : ℚ), (806756037859/549755813888 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(51572927759290047/1099511627776 : ℚ), (-616650274457413487/1099511627776 : ℚ), (-243532165700681163/1099511627776 : ℚ)], ![⟨(-296719409989/1099511627776 : ℚ), (74179852517/274877906944 : ℚ)⟩, ⟨(-1623741377507/1099511627776 : ℚ), (811870688747/549755813888 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(24198604495502339/549755813888 : ℚ), (-310272352435114235/549755813888 : ℚ), (-158177500793086265/549755813888 : ℚ)], ![⟨(-37477499833/137438953472 : ℚ), (149909999371/549755813888 : ℚ)⟩, ⟨(-1637781567545/1099511627776 : ℚ), (1637781567531/1099511627776 : ℚ)⟩]⟩
def slice42 : ScalarTangentTrace.Slice :=
  ⟨![(44632766855345231/1099511627776 : ℚ), (-161122123799074399/274877906944 : ℚ), (-360206958026087515/1099511627776 : ℚ)], ![⟨(-19005734675/68719476736 : ℚ), (152045877439/549755813888 : ℚ)⟩, ⟨(-828597327699/549755813888 : ℚ), (207149331923/137438953472 : ℚ)⟩]⟩
def slice43 : ScalarTangentTrace.Slice :=
  ⟨![(40566624005079167/1099511627776 : ℚ), (-679988993703150195/1099511627776 : ℚ), (-392025031310306139/1099511627776 : ℚ)], ![⟨(-154988629451/549755813888 : ℚ), (77494314745/274877906944 : ℚ)⟩, ⟨(-842021924887/549755813888 : ℚ), (52626370305/34359738368 : ℚ)⟩]⟩
def slice44 : ScalarTangentTrace.Slice :=
  ⟨![(36458313634349647/1099511627776 : ℚ), (-90124423181066423/137438953472 : ℚ), (-431101818975635177/1099511627776 : ℚ)], ![⟨(-318086934747/1099511627776 : ℚ), (39760866853/137438953472 : ℚ)⟩, ⟨(-26893373797/17179869184 : ℚ), (860587961497/549755813888 : ℚ)⟩]⟩
def slice45 : ScalarTangentTrace.Slice :=
  ⟨![(32515906791669987/1099511627776 : ℚ), (-190857746934992505/274877906944 : ℚ), (-239466853839029985/549755813888 : ℚ)], ![⟨(-164629570617/549755813888 : ℚ), (329259141311/1099511627776 : ℚ)⟩, ⟨(-886248521957/549755813888 : ℚ), (443124260975/274877906944 : ℚ)⟩]⟩
def slice46 : ScalarTangentTrace.Slice :=
  ⟨![(28888890277953483/1099511627776 : ℚ), (-100619700879509773/137438953472 : ℚ), (-536697133296208233/1099511627776 : ℚ)], ![⟨(-344600901279/1099511627776 : ℚ), (344600901355/1099511627776 : ℚ)⟩, ⟨(-1843157696355/1099511627776 : ℚ), (1843157696341/1099511627776 : ℚ)⟩]⟩
def slice47 : ScalarTangentTrace.Slice :=
  ⟨![(3209138167945575/137438953472 : ℚ), (-844772033893953619/1099511627776 : ℚ), (-605144532913254861/1099511627776 : ℚ)], ![⟨(-365465759121/1099511627776 : ℚ), (365465759197/1099511627776 : ℚ)⟩, ⟨(-242430287187/137438953472 : ℚ), (1939442297483/1099511627776 : ℚ)⟩]⟩
def slice48 : ScalarTangentTrace.Slice :=
  ⟨![(22921874085677317/1099511627776 : ℚ), (-883406983507156553/1099511627776 : ℚ), (-684514209332960101/1099511627776 : ℚ)], ![⟨(-196648017641/549755813888 : ℚ), (196648017679/549755813888 : ℚ)⟩, ⟨(-2068024188889/1099511627776 : ℚ), (517006047219/274877906944 : ℚ)⟩]⟩
def slice49 : ScalarTangentTrace.Slice :=
  ⟨![(22637524971052841/1099511627776 : ℚ), (-887824927336031955/1099511627776 : ℚ), (-86787866481719837/137438953472 : ℚ)], ![⟨(-395649339457/1099511627776 : ℚ), (395649339533/1099511627776 : ℚ)⟩, ⟨(-2078942120537/1099511627776 : ℚ), (519735530131/274877906944 : ℚ)⟩]⟩
def certs49 : List QuadraticTangentStepCertificate := []
def slices49 : List ScalarTangentTrace.Slice := []
theorem scalar_checked49 : ScalarTangentTrace.check slice49 certs49 slices49 = true := rfl
theorem integration_checked49 : QuadraticTangentTrace.check Leg6Tangent.Q0.state189 certs49 = true := rfl
def certs48 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step188 :: certs49
def slices48 : List ScalarTangentTrace.Slice := slice49 :: slices49
theorem inclusion48 (j : Fin 2) :
    ((slice48.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step188 j
      slice49.row slice48.row)).Included (slice49.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked48 : ScalarTangentTrace.check slice48 certs48 slices48 = true := by
  change (decide (∀ j, ((slice48.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step188 j slice49.row slice48.row)).Included
      (slice49.bounds j)) && ScalarTangentTrace.check slice49 certs49 slices49) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion48), scalar_checked49⟩
theorem integration_checked48 : QuadraticTangentTrace.check Leg6Tangent.Q0.state188 certs48 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step188_accepted integration_checked49
def certs47 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step187 :: certs48
def slices47 : List ScalarTangentTrace.Slice := slice48 :: slices48
theorem inclusion47 (j : Fin 2) :
    ((slice47.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step187 j
      slice48.row slice47.row)).Included (slice48.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked47 : ScalarTangentTrace.check slice47 certs47 slices47 = true := by
  change (decide (∀ j, ((slice47.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step187 j slice48.row slice47.row)).Included
      (slice48.bounds j)) && ScalarTangentTrace.check slice48 certs48 slices48) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion47), scalar_checked48⟩
theorem integration_checked47 : QuadraticTangentTrace.check Leg6Tangent.Q0.state187 certs47 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step187_accepted integration_checked48
def certs46 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step186 :: certs47
def slices46 : List ScalarTangentTrace.Slice := slice47 :: slices47
theorem inclusion46 (j : Fin 2) :
    ((slice46.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step186 j
      slice47.row slice46.row)).Included (slice47.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked46 : ScalarTangentTrace.check slice46 certs46 slices46 = true := by
  change (decide (∀ j, ((slice46.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step186 j slice47.row slice46.row)).Included
      (slice47.bounds j)) && ScalarTangentTrace.check slice47 certs47 slices47) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion46), scalar_checked47⟩
theorem integration_checked46 : QuadraticTangentTrace.check Leg6Tangent.Q0.state186 certs46 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step186_accepted integration_checked47
def certs45 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step185 :: certs46
def slices45 : List ScalarTangentTrace.Slice := slice46 :: slices46
theorem inclusion45 (j : Fin 2) :
    ((slice45.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step185 j
      slice46.row slice45.row)).Included (slice46.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked45 : ScalarTangentTrace.check slice45 certs45 slices45 = true := by
  change (decide (∀ j, ((slice45.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step185 j slice46.row slice45.row)).Included
      (slice46.bounds j)) && ScalarTangentTrace.check slice46 certs46 slices46) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion45), scalar_checked46⟩
theorem integration_checked45 : QuadraticTangentTrace.check Leg6Tangent.Q0.state185 certs45 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step185_accepted integration_checked46
def certs44 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step184 :: certs45
def slices44 : List ScalarTangentTrace.Slice := slice45 :: slices45
theorem inclusion44 (j : Fin 2) :
    ((slice44.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step184 j
      slice45.row slice44.row)).Included (slice45.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked44 : ScalarTangentTrace.check slice44 certs44 slices44 = true := by
  change (decide (∀ j, ((slice44.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step184 j slice45.row slice44.row)).Included
      (slice45.bounds j)) && ScalarTangentTrace.check slice45 certs45 slices45) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion44), scalar_checked45⟩
theorem integration_checked44 : QuadraticTangentTrace.check Leg6Tangent.Q0.state184 certs44 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step184_accepted integration_checked45
def certs43 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step183 :: certs44
def slices43 : List ScalarTangentTrace.Slice := slice44 :: slices44
theorem inclusion43 (j : Fin 2) :
    ((slice43.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step183 j
      slice44.row slice43.row)).Included (slice44.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked43 : ScalarTangentTrace.check slice43 certs43 slices43 = true := by
  change (decide (∀ j, ((slice43.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step183 j slice44.row slice43.row)).Included
      (slice44.bounds j)) && ScalarTangentTrace.check slice44 certs44 slices44) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion43), scalar_checked44⟩
theorem integration_checked43 : QuadraticTangentTrace.check Leg6Tangent.Q0.state183 certs43 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step183_accepted integration_checked44
def certs42 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step182 :: certs43
def slices42 : List ScalarTangentTrace.Slice := slice43 :: slices43
theorem inclusion42 (j : Fin 2) :
    ((slice42.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step182 j
      slice43.row slice42.row)).Included (slice43.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked42 : ScalarTangentTrace.check slice42 certs42 slices42 = true := by
  change (decide (∀ j, ((slice42.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step182 j slice43.row slice42.row)).Included
      (slice43.bounds j)) && ScalarTangentTrace.check slice43 certs43 slices43) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion42), scalar_checked43⟩
theorem integration_checked42 : QuadraticTangentTrace.check Leg6Tangent.Q0.state182 certs42 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step182_accepted integration_checked43
def certs41 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step181 :: certs42
def slices41 : List ScalarTangentTrace.Slice := slice42 :: slices42
theorem inclusion41 (j : Fin 2) :
    ((slice41.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step181 j
      slice42.row slice41.row)).Included (slice42.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := by
  change (decide (∀ j, ((slice41.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step181 j slice42.row slice41.row)).Included
      (slice42.bounds j)) && ScalarTangentTrace.check slice42 certs42 slices42) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion41), scalar_checked42⟩
theorem integration_checked41 : QuadraticTangentTrace.check Leg6Tangent.Q0.state181 certs41 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step181_accepted integration_checked42
def certs40 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step180 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step180 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step180 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check Leg6Tangent.Q0.state180 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step180_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step179 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step179 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step179 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check Leg6Tangent.Q0.state179 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step179_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step178 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step178 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step178 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check Leg6Tangent.Q0.state178 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step178_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step177 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step177 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step177 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check Leg6Tangent.Q0.state177 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step177_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step176 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step176 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step176 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check Leg6Tangent.Q0.state176 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step176_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step175 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step175 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step175 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check Leg6Tangent.Q0.state175 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step175_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step174 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step174 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step174 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check Leg6Tangent.Q0.state174 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step174_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step173 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step173 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step173 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check Leg6Tangent.Q0.state173 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step173_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step172 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step172 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step172 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check Leg6Tangent.Q0.state172 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step172_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step171 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step171 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step171 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check Leg6Tangent.Q0.state171 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step171_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step170 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step170 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step170 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg6Tangent.Q0.state170 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step170_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step169 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step169 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step169 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg6Tangent.Q0.state169 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step169_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step168 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step168 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step168 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg6Tangent.Q0.state168 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step168_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step167 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step167 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step167 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg6Tangent.Q0.state167 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step167_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step166 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step166 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step166 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg6Tangent.Q0.state166 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step166_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step165 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step165 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step165 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg6Tangent.Q0.state165 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step165_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step164 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step164 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step164 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg6Tangent.Q0.state164 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step164_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step163 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step163 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step163 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg6Tangent.Q0.state163 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step163_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step162 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step162 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step162 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg6Tangent.Q0.state162 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step162_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step161 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step161 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step161 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg6Tangent.Q0.state161 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step161_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step160 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step160 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step160 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg6Tangent.Q0.state160 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step160_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step159 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step159 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step159 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg6Tangent.Q0.state159 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step159_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step158 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step158 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step158 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg6Tangent.Q0.state158 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step158_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step157 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step157 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step157 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg6Tangent.Q0.state157 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step157_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step156 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step156 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step156 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg6Tangent.Q0.state156 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step156_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step155 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step155 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step155 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg6Tangent.Q0.state155 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step155_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step154 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step154 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step154 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg6Tangent.Q0.state154 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step154_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step153 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step153 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step153 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg6Tangent.Q0.state153 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step153_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step152 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step152 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step152 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg6Tangent.Q0.state152 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step152_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step151 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step151 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step151 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg6Tangent.Q0.state151 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step151_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step150 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step150 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step150 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg6Tangent.Q0.state150 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step150_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step149 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step149 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step149 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg6Tangent.Q0.state149 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step149_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step148 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step148 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step148 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg6Tangent.Q0.state148 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step148_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step147 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step147 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step147 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg6Tangent.Q0.state147 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step147_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step146 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step146 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step146 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg6Tangent.Q0.state146 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step146_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step145 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step145 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step145 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg6Tangent.Q0.state145 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step145_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step144 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step144 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step144 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg6Tangent.Q0.state144 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step144_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step143 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step143 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step143 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg6Tangent.Q0.state143 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step143_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step142 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step142 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step142 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg6Tangent.Q0.state142 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step142_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step141 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step141 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step141 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg6Tangent.Q0.state141 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step141_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg6Tangent.Q0.step140 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q0.step140 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q0.step140 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg6Tangent.Q0.state140 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q0.step140_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg6Tangent.Q0.state140.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg6Tangent.Q0.state140 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg6Tangent.Q0.state140.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg6ProjectedModels.before 0).take 140
theorem split_before : earlyTrace ++ certs0 = Leg6ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg6ProjectedModels.initial 0) earlyTrace = Leg6Tangent.Q0.state140 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg6Tangent.Q0.state140 certs0 = (Leg6ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg6ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice49.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg6ProjectedModels.step 0).input (terminal 0 0)
      (slice49.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 5).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 5).chart v) (SectionLegWindow.sourceDirection 6 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg6ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg6ProjectedModels.before_checked 0) 140)
    (Leg6ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg6Tangent.Q0.state140 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-20212962181307/1099511627776 : ℚ), (-18412493936169/1099511627776 : ℚ)⟩, ⟨(-6149111918925/549755813888 : ℚ), (-7112703762079/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice49.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow6.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg6ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg6ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg6ScalarQuarter0
