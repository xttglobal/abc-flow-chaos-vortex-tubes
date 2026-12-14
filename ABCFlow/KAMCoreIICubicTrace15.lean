/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicInitial
import ABCFlow.KAMCoreIICubicObservable8
import ABCFlow.KAMCoreIICubicObservable9
import ABCFlow.KAMCoreIICubicObservable10
import ABCFlow.KAMCoreIICubicObservable11
import ABCFlow.KAMCoreIICubicObservable12
import ABCFlow.KAMCoreIICubicObservable13
import ABCFlow.KAMCoreIICubicObservable14
import ABCFlow.KAMCoreIICubicObservable15
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace15
open FramedCubicObservable
def bound8_k000 : RationalInterval := ⟨(-137788539066993668708967465575/1267650600228229401496703205376),(-137788509121147283223883932213/1267650600228229401496703205376)⟩
def bound8_k001 : RationalInterval := ⟨(-2473368270941187522722744086191/1267650600228229401496703205376),(-2473367998154721873666336221319/1267650600228229401496703205376)⟩
def bound8_k011 : RationalInterval := ⟨(1452171219016846427080429860283/158456325028528675187087900672),(11617370681917013160223158852773/1267650600228229401496703205376)⟩
def bound8_k111 : RationalInterval := ⟨(-40397056016366959141896558902675/1267650600228229401496703205376),(-20198527397661108942002960259203/633825300114114700748351602688)⟩
def bound9_k000 : RationalInterval := ⟨(-157240813365062345310694883943/1267650600228229401496703205376),(-157240779473918571060980998709/1267650600228229401496703205376)⟩
def bound9_k001 : RationalInterval := ⟨(-2540562890732888801614559555247/1267650600228229401496703205376),(-2540562580994136008404099262599/1267650600228229401496703205376)⟩
def bound9_k011 : RationalInterval := ⟨(1647951375987691912252525049275/158456325028528675187087900672),(13183612067364387879778068225189/1267650600228229401496703205376)⟩
def bound9_k111 : RationalInterval := ⟨(-46995029658786856951454567923091/1267650600228229401496703205376),(-23497514129786542568067809204355/633825300114114700748351602688)⟩
def bound10_k000 : RationalInterval := ⟨(-189119606851073462074749567591/1267650600228229401496703205376),(-189119568697578885293522412085/1267650600228229401496703205376)⟩
def bound10_k001 : RationalInterval := ⟨(-2512068931141913128604976131759/1267650600228229401496703205376),(-2512068583299104608138223282311/1267650600228229401496703205376)⟩
def bound10_k011 : RationalInterval := ⟨(1837231101771140032723935753659/158456325028528675187087900672),(14697850008266687387023123176613/1267650600228229401496703205376)⟩
def bound10_k111 : RationalInterval := ⟨(-53469106654940999420984238701971/1267650600228229401496703205376),(-26734552534459678107108936833155/633825300114114700748351602688)⟩
def bound11_k000 : RationalInterval := ⟨(-238315108588285777651407602279/1267650600228229401496703205376),(-238315065725106854551210549813/1267650600228229401496703205376)⟩
def bound11_k001 : RationalInterval := ⟨(-2375063059753580361129290215087/1267650600228229401496703205376),(-2375062670049344929892530514055/1267650600228229401496703205376)⟩
def bound11_k011 : RationalInterval := ⟨(2012857781177030134942283789755/158456325028528675187087900672),(16102863587181662736838322838693/1267650600228229401496703205376)⟩
def bound11_k111 : RationalInterval := ⟨(-59634633457231762033011216776595/1267650600228229401496703205376),(-29817315838965449514719602071683/633825300114114700748351602688)⟩
def bound12_k000 : RationalInterval := ⟨(-308796763845273073058290418279/1267650600228229401496703205376),(-308796715926533352257069376053/1267650600228229401496703205376)⟩
def bound12_k001 : RationalInterval := ⟨(-2122954090010297115486995721903/1267650600228229401496703205376),(-2122953655453956390530068113543/1267650600228229401496703205376)⟩
def bound12_k011 : RationalInterval := ⟨(2169021804860521173059499652539/158456325028528675187087900672),(17352175930862065654978687556773/1267650600228229401496703205376)⟩
def bound12_k111 : RationalInterval := ⟨(-65349741747199096265937018322323/1267650600228229401496703205376),(-32674869879481746177251491502211/633825300114114700748351602688)⟩
def bound13_k000 : RationalInterval := ⟨(-403143616937718440792683790951/1267650600228229401496703205376),(-403143563644058665514342146613/1267650600228229401496703205376)⟩
def bound13_k001 : RationalInterval := ⟨(-1756569980182006815651208736431/1267650600228229401496703205376),(-1756569497744836004371926214791/1267650600228229401496703205376)⟩
def bound13_k011 : RationalInterval := ⟨(2302069434869700665550278686139/158456325028528675187087900672),(18416557136850129479867054447781/1267650600228229401496703205376)⟩
def bound13_k111 : RationalInterval := ⟨(-70526780150590179769620282375571/1267650600228229401496703205376),(-35263388967235785011055347161219/633825300114114700748351602688)⟩
def bound14_k000 : RationalInterval := ⟨(-522333711238814049303465902695/1267650600228229401496703205376),(-522333652343108683140454801973/1267650600228229401496703205376)⟩
def bound14_k001 : RationalInterval := ⟨(-1284189790860722811114795937455/1267650600228229401496703205376),(-1284189258221890924739575539847/1267650600228229401496703205376)⟩
def bound14_k011 : RationalInterval := ⟨(2410857838029163712537690830267/158456325028528675187087900672),(19286864537816083178289941732517/1267650600228229401496703205376)⟩
def bound14_k111 : RationalInterval := ⟨(-75134296787931670211504028679571/1267650600228229401496703205376),(-37567147163297939903077471803523/633825300114114700748351602688)⟩
def bound15_k000 : RationalInterval := ⟨(-665790214138718986733247349351/1267650600228229401496703205376),(-665790149534899251261736870453/1267650600228229401496703205376)⟩
def bound15_k001 : RationalInterval := ⟨(-720535062702150988746460081839/1267650600228229401496703205376),(-720534478585373921675522205831/1267650600228229401496703205376)⟩
def bound15_k011 : RationalInterval := ⟨(2496670277253333317193002841531/158456325028528675187087900672),(19973364233790637408992576429221/1267650600228229401496703205376)⟩
def bound15_k111 : RationalInterval := ⟨(-79191244502860785752757077179795/1267650600228229401496703205376),(-39595620891398940249292731111555/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state16.MemAt ξ (coverFlow (1/1) y) ∧
    KAMCoreIIJetStep15.output.Mem KAMCoreIIC0.Family.state16.remainderFrame (SourceJet3.actual (1/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable15.weight_k000 KAMCoreIIJetStep15.context.step.inverse)
      (SourceJet3.actual (1/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound15_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable15.weight_k001 KAMCoreIIJetStep15.context.step.inverse)
      (SourceJet3.actual (1/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound15_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable15.weight_k011 KAMCoreIIJetStep15.context.step.inverse)
      (SourceJet3.actual (1/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound15_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable15.weight_k111 KAMCoreIIJetStep15.context.step.inverse)
      (SourceJet3.actual (1/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound15_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicInitial.actual_bounds hy
  have ht8 : (KAMCoreIIJetStep8.context.step.position.time : ℝ)+(1/2)=(9/16) := by
    change (((1/16) : ℚ) : ℝ)+(1/2)=(9/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable8.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht8] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicInitial.bound_k000.add KAMCoreIICubicObservable8.increment_k000 = bound8_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable8.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht8] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicInitial.bound_k001.add KAMCoreIICubicObservable8.increment_k001 = bound8_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable8.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht8] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicInitial.bound_k011.add KAMCoreIICubicObservable8.increment_k011 = bound8_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable8.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht8] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicInitial.bound_k111.add KAMCoreIICubicObservable8.increment_k111 = bound8_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep8.certificate.sound KAMCoreIIJetStep8.context_accepted KAMCoreIIJetStep8.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep8.certificate.context = KAMCoreIIJetStep8.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht8] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht9 : (KAMCoreIIJetStep9.context.step.position.time : ℝ)+(9/16)=(5/8) := by
    change (((1/16) : ℚ) : ℝ)+(9/16)=(5/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable9.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht9] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound8_k000.add KAMCoreIICubicObservable9.increment_k000 = bound9_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable9.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht9] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound8_k001.add KAMCoreIICubicObservable9.increment_k001 = bound9_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable9.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht9] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound8_k011.add KAMCoreIICubicObservable9.increment_k011 = bound9_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable9.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht9] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound8_k111.add KAMCoreIICubicObservable9.increment_k111 = bound9_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep9.certificate.sound KAMCoreIIJetStep9.context_accepted KAMCoreIIJetStep9.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep9.certificate.context = KAMCoreIIJetStep9.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht9] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht10 : (KAMCoreIIJetStep10.context.step.position.time : ℝ)+(5/8)=(11/16) := by
    change (((1/16) : ℚ) : ℝ)+(5/8)=(11/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable10.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht10] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound9_k000.add KAMCoreIICubicObservable10.increment_k000 = bound10_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable10.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht10] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound9_k001.add KAMCoreIICubicObservable10.increment_k001 = bound10_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable10.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht10] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound9_k011.add KAMCoreIICubicObservable10.increment_k011 = bound10_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable10.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht10] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound9_k111.add KAMCoreIICubicObservable10.increment_k111 = bound10_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep10.certificate.sound KAMCoreIIJetStep10.context_accepted KAMCoreIIJetStep10.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep10.certificate.context = KAMCoreIIJetStep10.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht10] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht11 : (KAMCoreIIJetStep11.context.step.position.time : ℝ)+(11/16)=(3/4) := by
    change (((1/16) : ℚ) : ℝ)+(11/16)=(3/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable11.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht11] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound10_k000.add KAMCoreIICubicObservable11.increment_k000 = bound11_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable11.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht11] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound10_k001.add KAMCoreIICubicObservable11.increment_k001 = bound11_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable11.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht11] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound10_k011.add KAMCoreIICubicObservable11.increment_k011 = bound11_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable11.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht11] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound10_k111.add KAMCoreIICubicObservable11.increment_k111 = bound11_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep11.certificate.sound KAMCoreIIJetStep11.context_accepted KAMCoreIIJetStep11.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep11.certificate.context = KAMCoreIIJetStep11.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht11] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht12 : (KAMCoreIIJetStep12.context.step.position.time : ℝ)+(3/4)=(13/16) := by
    change (((1/16) : ℚ) : ℝ)+(3/4)=(13/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable12.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht12] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound11_k000.add KAMCoreIICubicObservable12.increment_k000 = bound12_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable12.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht12] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound11_k001.add KAMCoreIICubicObservable12.increment_k001 = bound12_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable12.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht12] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound11_k011.add KAMCoreIICubicObservable12.increment_k011 = bound12_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable12.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht12] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound11_k111.add KAMCoreIICubicObservable12.increment_k111 = bound12_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep12.certificate.sound KAMCoreIIJetStep12.context_accepted KAMCoreIIJetStep12.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep12.certificate.context = KAMCoreIIJetStep12.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht12] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht13 : (KAMCoreIIJetStep13.context.step.position.time : ℝ)+(13/16)=(7/8) := by
    change (((1/16) : ℚ) : ℝ)+(13/16)=(7/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable13.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht13] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound12_k000.add KAMCoreIICubicObservable13.increment_k000 = bound13_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable13.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht13] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound12_k001.add KAMCoreIICubicObservable13.increment_k001 = bound13_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable13.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht13] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound12_k011.add KAMCoreIICubicObservable13.increment_k011 = bound13_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable13.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht13] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound12_k111.add KAMCoreIICubicObservable13.increment_k111 = bound13_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep13.certificate.sound KAMCoreIIJetStep13.context_accepted KAMCoreIIJetStep13.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep13.certificate.context = KAMCoreIIJetStep13.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht13] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht14 : (KAMCoreIIJetStep14.context.step.position.time : ℝ)+(7/8)=(15/16) := by
    change (((1/16) : ℚ) : ℝ)+(7/8)=(15/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable14.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht14] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound13_k000.add KAMCoreIICubicObservable14.increment_k000 = bound14_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable14.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht14] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound13_k001.add KAMCoreIICubicObservable14.increment_k001 = bound14_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable14.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht14] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound13_k011.add KAMCoreIICubicObservable14.increment_k011 = bound14_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable14.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht14] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound13_k111.add KAMCoreIICubicObservable14.increment_k111 = bound14_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep14.certificate.sound KAMCoreIIJetStep14.context_accepted KAMCoreIIJetStep14.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep14.certificate.context = KAMCoreIIJetStep14.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht14] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht15 : (KAMCoreIIJetStep15.context.step.position.time : ℝ)+(15/16)=(1/1) := by
    change (((1/16) : ℚ) : ℝ)+(15/16)=(1/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable15.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht15] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound14_k000.add KAMCoreIICubicObservable15.increment_k000 = bound15_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable15.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht15] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound14_k001.add KAMCoreIICubicObservable15.increment_k001 = bound15_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable15.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht15] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound14_k011.add KAMCoreIICubicObservable15.increment_k011 = bound15_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable15.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht15] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound14_k111.add KAMCoreIICubicObservable15.increment_k111 = bound15_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep15.certificate.sound KAMCoreIIJetStep15.context_accepted KAMCoreIIJetStep15.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep15.certificate.context = KAMCoreIIJetStep15.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht15] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace15
