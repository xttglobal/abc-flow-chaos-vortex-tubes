/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace15
import ABCFlow.KAMCoreIICubicObservable16
import ABCFlow.KAMCoreIICubicObservable17
import ABCFlow.KAMCoreIICubicObservable18
import ABCFlow.KAMCoreIICubicObservable19
import ABCFlow.KAMCoreIICubicObservable20
import ABCFlow.KAMCoreIICubicObservable21
import ABCFlow.KAMCoreIICubicObservable22
import ABCFlow.KAMCoreIICubicObservable23
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace23
open FramedCubicObservable
def bound16_k000 : RationalInterval := ⟨(-831627000350428867879536771687/1267650600228229401496703205376),(-831626930045412292127167996469/1267650600228229401496703205376)⟩
def bound16_k001 : RationalInterval := ⟨(-85048920325912823337172446895/1267650600228229401496703205376),(-85048284446418963932625889415/1267650600228229401496703205376)⟩
def bound16_k011 : RationalInterval := ⟨(2562804668552153699729590121915/158456325028528675187087900672),(20502439549567519645552447872165/1267650600228229401496703205376)⟩
def bound16_k111 : RationalInterval := ⟨(-82756281671967894539288009670035/1267650600228229401496703205376),(-41378139341831406629386778368131/633825300114114700748351602688)⟩
def bound17_k000 : RationalInterval := ⟨(-1017009743704908936300700451431/1267650600228229401496703205376),(-1017009667808223063205123842613/1267650600228229401496703205376)⟩
def bound17_k001 : RationalInterval := ⟨(600127556756530968611685290321/1267650600228229401496703205376),(600128244284602391393762678649/1267650600228229401496703205376)⟩
def bound17_k011 : RationalInterval := ⟨(2613988089742383267047291942331/158456325028528675187087900672),(20911907107517082289514097958053/1267650600228229401496703205376)⟩
def bound17_k111 : RationalInterval := ⟨(-85915174789895160031512724667795/1267650600228229401496703205376),(-42957585761448911103449486383235/633825300114114700748351602688)⟩
def bound18_k000 : RationalInterval := ⟨(-1218549515905855557322216391271/1267650600228229401496703205376),(-1218549434610038278152775393845/1267650600228229401496703205376)⟩
def bound18_k001 : RationalInterval := ⟨(1312110916094266110228804292945/1267650600228229401496703205376),(1312111654551492077513739999097/1267650600228229401496703205376)⟩
def bound18_k011 : RationalInterval := ⟨(2655760155759387360201877943739/158456325028528675187087900672),(21246083825507005041369491201189/1267650600228229401496703205376)⟩
def bound18_k111 : RationalInterval := ⟨(-88768706684356120042075696561555/1267650600228229401496703205376),(-44384351564842057115485350451331/633825300114114700748351602688)⟩
def bound19_k000 : RationalInterval := ⟨(-1432665113112984126112599982695/1267650600228229401496703205376),(-1432665026465305222558175322677/1267650600228229401496703205376)⟩
def bound19_k001 : RationalInterval := ⟨(2028902897076614036176405418321/1267650600228229401496703205376),(2028903686767365825180407043961/1267650600228229401496703205376)⟩
def bound19_k011 : RationalInterval := ⟨(2693929408523125974572089406907/158456325028528675187087900672),(21551438041537158109698237422757/1267650600228229401496703205376)⟩
def bound19_k111 : RationalInterval := ⟨(-91422590412430802115927428988307/1267650600228229401496703205376),(-45711293279233069158203996297347/633825300114114700748351602688)⟩
def bound20_k000 : RationalInterval := ⟨(-1655876329209524066326752346727/1267650600228229401496703205376),(-1655876237207677695378130330165/1267650600228229401496703205376)⟩
def bound20_k001 : RationalInterval := ⟨(2730559769961565678813911863633/1267650600228229401496703205376),(2730560611473833256886471366521/1267650600228229401496703205376)⟩
def bound20_k011 : RationalInterval := ⟨(2734159914884926696715432162747/158456325028528675187087900672),(21873282290886248317830763142309/1267650600228229401496703205376)⟩
def bound20_k111 : RationalInterval := ⟨(-93980027590284106499878353272211/1267650600228229401496703205376),(-46990011712635798525486532188291/633825300114114700748351602688)⟩
def bound21_k000 : RationalInterval := ⟨(-1885014291934203521311033344615/1267650600228229401496703205376),(-1885014194578189682968213971509/1267650600228229401496703205376)⟩
def bound21_k001 : RationalInterval := ⟨(3399883721692950195581899395409/1267650600228229401496703205376),(3399884615641240724678466213753/1267650600228229401496703205376)⟩
def bound21_k011 : RationalInterval := ⟨(2781704688132609834334502450619/158456325028528675187087900672),(22253640679640088884521751043237/1267650600228229401496703205376)⟩
def bound21_k111 : RationalInterval := ⟨(-96536913925770178876856070995347/1267650600228229401496703205376),(-48268454719605660278807490517123/633825300114114700748351602688)⟩
def bound22_k000 : RationalInterval := ⟨(-2117352216970382942658700329575/1267650600228229401496703205376),(-2117352114219849384260443955765/1267650600228229401496703205376)⟩
def bound22_k001 : RationalInterval := ⟨(4022690343359056416638153937233/1267650600228229401496703205376),(4022691290570014615561837352825/1267650600228229401496703205376)⟩
def bound22_k011 : RationalInterval := ⟨(2841274924612842725856485504443/158456325028528675187087900672),(22730202778698839882695436164261/1267650600228229401496703205376)⟩
def bound22_k111 : RationalInterval := ⟨(-99179325083785362844143733079443/1267650600228229401496703205376),(-49589660132999536890191573997699/633825300114114700748351602688)⟩
def bound23_k000 : RationalInterval := ⟨(-2350669682745782012634610352743/1267650600228229401496703205376),(-2350669574553458952492036252213/1267650600228229401496703205376)⟩
def bound23_k001 : RationalInterval := ⟨(4587742614574820607967190208849/1267650600228229401496703205376),(4587743615790927925684799674233/1267650600228229401496703205376)⟩
def bound23_k011 : RationalInterval := ⟨(2917019751597161892712005957051/158456325028528675187087900672),(23336161605387396177910783040677/1267650600228229401496703205376)⟩
def bound23_k111 : RationalInterval := ⟨(-101982769245205715937789918215571/1267650600228229401496703205376),(-50991382044284439570524682901635/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state24.MemAt ξ (coverFlow (3/2) y) ∧
    KAMCoreIIJetStep23.output.Mem KAMCoreIIC0.Family.state24.remainderFrame (SourceJet3.actual (3/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable23.weight_k000 KAMCoreIIJetStep23.context.step.inverse)
      (SourceJet3.actual (3/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound23_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable23.weight_k001 KAMCoreIIJetStep23.context.step.inverse)
      (SourceJet3.actual (3/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound23_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable23.weight_k011 KAMCoreIIJetStep23.context.step.inverse)
      (SourceJet3.actual (3/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound23_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable23.weight_k111 KAMCoreIIJetStep23.context.step.inverse)
      (SourceJet3.actual (3/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound23_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace15.actual_bounds hy
  have ht16 : (KAMCoreIIJetStep16.context.step.position.time : ℝ)+(1/1)=(17/16) := by
    change (((1/16) : ℚ) : ℝ)+(1/1)=(17/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable16.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht16] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace15.bound15_k000.add KAMCoreIICubicObservable16.increment_k000 = bound16_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable16.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht16] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace15.bound15_k001.add KAMCoreIICubicObservable16.increment_k001 = bound16_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable16.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht16] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace15.bound15_k011.add KAMCoreIICubicObservable16.increment_k011 = bound16_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable16.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht16] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace15.bound15_k111.add KAMCoreIICubicObservable16.increment_k111 = bound16_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep16.certificate.sound KAMCoreIIJetStep16.context_accepted KAMCoreIIJetStep16.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep16.certificate.context = KAMCoreIIJetStep16.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht16] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht17 : (KAMCoreIIJetStep17.context.step.position.time : ℝ)+(17/16)=(9/8) := by
    change (((1/16) : ℚ) : ℝ)+(17/16)=(9/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable17.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht17] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound16_k000.add KAMCoreIICubicObservable17.increment_k000 = bound17_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable17.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht17] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound16_k001.add KAMCoreIICubicObservable17.increment_k001 = bound17_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable17.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht17] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound16_k011.add KAMCoreIICubicObservable17.increment_k011 = bound17_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable17.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht17] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound16_k111.add KAMCoreIICubicObservable17.increment_k111 = bound17_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep17.certificate.sound KAMCoreIIJetStep17.context_accepted KAMCoreIIJetStep17.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep17.certificate.context = KAMCoreIIJetStep17.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht17] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht18 : (KAMCoreIIJetStep18.context.step.position.time : ℝ)+(9/8)=(19/16) := by
    change (((1/16) : ℚ) : ℝ)+(9/8)=(19/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable18.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht18] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound17_k000.add KAMCoreIICubicObservable18.increment_k000 = bound18_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable18.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht18] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound17_k001.add KAMCoreIICubicObservable18.increment_k001 = bound18_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable18.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht18] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound17_k011.add KAMCoreIICubicObservable18.increment_k011 = bound18_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable18.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht18] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound17_k111.add KAMCoreIICubicObservable18.increment_k111 = bound18_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep18.certificate.sound KAMCoreIIJetStep18.context_accepted KAMCoreIIJetStep18.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep18.certificate.context = KAMCoreIIJetStep18.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht18] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht19 : (KAMCoreIIJetStep19.context.step.position.time : ℝ)+(19/16)=(5/4) := by
    change (((1/16) : ℚ) : ℝ)+(19/16)=(5/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable19.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht19] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound18_k000.add KAMCoreIICubicObservable19.increment_k000 = bound19_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable19.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht19] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound18_k001.add KAMCoreIICubicObservable19.increment_k001 = bound19_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable19.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht19] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound18_k011.add KAMCoreIICubicObservable19.increment_k011 = bound19_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable19.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht19] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound18_k111.add KAMCoreIICubicObservable19.increment_k111 = bound19_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep19.certificate.sound KAMCoreIIJetStep19.context_accepted KAMCoreIIJetStep19.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep19.certificate.context = KAMCoreIIJetStep19.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht19] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht20 : (KAMCoreIIJetStep20.context.step.position.time : ℝ)+(5/4)=(21/16) := by
    change (((1/16) : ℚ) : ℝ)+(5/4)=(21/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable20.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht20] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound19_k000.add KAMCoreIICubicObservable20.increment_k000 = bound20_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable20.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht20] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound19_k001.add KAMCoreIICubicObservable20.increment_k001 = bound20_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable20.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht20] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound19_k011.add KAMCoreIICubicObservable20.increment_k011 = bound20_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable20.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht20] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound19_k111.add KAMCoreIICubicObservable20.increment_k111 = bound20_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep20.certificate.sound KAMCoreIIJetStep20.context_accepted KAMCoreIIJetStep20.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep20.certificate.context = KAMCoreIIJetStep20.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht20] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht21 : (KAMCoreIIJetStep21.context.step.position.time : ℝ)+(21/16)=(11/8) := by
    change (((1/16) : ℚ) : ℝ)+(21/16)=(11/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable21.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht21] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound20_k000.add KAMCoreIICubicObservable21.increment_k000 = bound21_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable21.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht21] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound20_k001.add KAMCoreIICubicObservable21.increment_k001 = bound21_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable21.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht21] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound20_k011.add KAMCoreIICubicObservable21.increment_k011 = bound21_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable21.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht21] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound20_k111.add KAMCoreIICubicObservable21.increment_k111 = bound21_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep21.certificate.sound KAMCoreIIJetStep21.context_accepted KAMCoreIIJetStep21.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep21.certificate.context = KAMCoreIIJetStep21.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht21] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht22 : (KAMCoreIIJetStep22.context.step.position.time : ℝ)+(11/8)=(23/16) := by
    change (((1/16) : ℚ) : ℝ)+(11/8)=(23/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable22.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht22] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound21_k000.add KAMCoreIICubicObservable22.increment_k000 = bound22_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable22.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht22] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound21_k001.add KAMCoreIICubicObservable22.increment_k001 = bound22_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable22.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht22] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound21_k011.add KAMCoreIICubicObservable22.increment_k011 = bound22_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable22.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht22] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound21_k111.add KAMCoreIICubicObservable22.increment_k111 = bound22_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep22.certificate.sound KAMCoreIIJetStep22.context_accepted KAMCoreIIJetStep22.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep22.certificate.context = KAMCoreIIJetStep22.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht22] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht23 : (KAMCoreIIJetStep23.context.step.position.time : ℝ)+(23/16)=(3/2) := by
    change (((1/16) : ℚ) : ℝ)+(23/16)=(3/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable23.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht23] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound22_k000.add KAMCoreIICubicObservable23.increment_k000 = bound23_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable23.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht23] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound22_k001.add KAMCoreIICubicObservable23.increment_k001 = bound23_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable23.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht23] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound22_k011.add KAMCoreIICubicObservable23.increment_k011 = bound23_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable23.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht23] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound22_k111.add KAMCoreIICubicObservable23.increment_k111 = bound23_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep23.certificate.sound KAMCoreIIJetStep23.context_accepted KAMCoreIIJetStep23.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep23.certificate.context = KAMCoreIIJetStep23.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht23] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace23
