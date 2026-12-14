/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace119
import ABCFlow.KAMCoreIICubicObservable120
import ABCFlow.KAMCoreIICubicObservable121
import ABCFlow.KAMCoreIICubicObservable122
import ABCFlow.KAMCoreIICubicObservable123
import ABCFlow.KAMCoreIICubicObservable124
import ABCFlow.KAMCoreIICubicObservable125
import ABCFlow.KAMCoreIICubicObservable126
import ABCFlow.KAMCoreIICubicObservable127
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace127
open FramedCubicObservable
def bound120_k000 : RationalInterval := ⟨(-308589514987059037658310902104679/1267650600228229401496703205376),(-308587299123816858231436551774773/1267650600228229401496703205376)⟩
def bound120_k001 : RationalInterval := ⟨(-1036042965408081379245767680437935/1267650600228229401496703205376),(-1036036337964746289682578660518023/1267650600228229401496703205376)⟩
def bound120_k011 : RationalInterval := ⟨(298620258860503397336280178816443/158456325028528675187087900672),(2388969754483141197081446616947877/1267650600228229401496703205376)⟩
def bound120_k111 : RationalInterval := ⟨(-1956632709049236315770869496315283/1267650600228229401496703205376),(-978314439239279889159499452569731/633825300114114700748351602688)⟩
def bound121_k000 : RationalInterval := ⟨(-409748154169298456875101322560103/1267650600228229401496703205376),(-409745781463225839130205986087477/1267650600228229401496703205376)⟩
def bound121_k001 : RationalInterval := ⟨(-969203249909046876520733402312367/1267650600228229401496703205376),(-969196414224213356443581929613447/1267650600228229401496703205376)⟩
def bound121_k011 : RationalInterval := ⟨(307655048235561288705350384154043/158456325028528675187087900672),(2461248272042051749828119580662949/1267650600228229401496703205376)⟩
def bound121_k111 : RationalInterval := ⟨(-2093838663077816145019635990691219/1267650600228229401496703205376),(-1046917363106300353195874630031491/633825300114114700748351602688)⟩
def bound122_k000 : RationalInterval := ⟨(-532640169861653232454031159673447/1267650600228229401496703205376),(-532637616341872641235215269618229/1267650600228229401496703205376)⟩
def bound122_k001 : RationalInterval := ⟨(-872406762878113888913568624914095/1267650600228229401496703205376),(-872399706021157368680728841545863/1267650600228229401496703205376)⟩
def bound122_k011 : RationalInterval := ⟨(314858652878196027870182237730235/158456325028528675187087900672),(2518877327025646486878513038122149/1267650600228229401496703205376)⟩
def bound122_k111 : RationalInterval := ⟨(-2236913783950774416883369628302739/1267650600228229401496703205376),(-1118454864143240353947646668626051/633825300114114700748351602688)⟩
def bound123_k000 : RationalInterval := ⟨(-679716212681008679267259773174375/1267650600228229401496703205376),(-679713451465300183964973667312181/1267650600228229401496703205376)⟩
def bound123_k001 : RationalInterval := ⟨(-741073587386303113453835513605807/1267650600228229401496703205376),(-741066296334793036933242943826055/1267650600228229401496703205376)⟩
def bound123_k011 : RationalInterval := ⟨(319741679064347671076121946551739/158456325028528675187087900672),(2557941770401278775806539144912037/1267650600228229401496703205376)⟩
def bound123_k111 : RationalInterval := ⟨(-2384696077469068568787242900684179/1267650600228229401496703205376),(-1192345944292010271698901763676291/633825300114114700748351602688)⟩
def bound124_k000 : RationalInterval := ⟨(-853280205159800413386300464644711/1267650600228229401496703205376),(-853277206386600071752623337628213/1267650600228229401496703205376)⟩
def bound124_k001 : RationalInterval := ⟨(-570540062782383377294260727295663/1267650600228229401496703205376),(-570532525826184797150025363089543/1267650600228229401496703205376)⟩
def bound124_k011 : RationalInterval := ⟨(321758463297537771217657067664827/158456325028528675187087900672),(2574076294479355071174349890280613/1267650600228229401496703205376)⟩
def bound124_k111 : RationalInterval := ⟨(-2535534114258120688784228026842515/1267650600228229401496703205376),(-1267764888403679274355746123602051/633825300114114700748351602688)⟩
def bound125_k000 : RationalInterval := ⟨(-1055313036188134135190231224500839/1267650600228229401496703205376),(-1055309767146694219522965724062261/1267650600228229401496703205376)⟩
def bound125_k001 : RationalInterval := ⟨(-356269430460980724791201193897647/1267650600228229401496703205376),(-356261608305174915365076775331975/1267650600228229401496703205376)⟩
def bound125_k011 : RationalInterval := ⟨(320314136676515552382498055583163/158456325028528675187087900672),(2562521947816889093875686487121061/1267650600228229401496703205376)⟩
def bound125_k111 : RationalInterval := ⟨(-2687191338602795074043988943994259/1267650600228229401496703205376),(-1343593418393625455228748487252099/633825300114114700748351602688)⟩
def bound126_k000 : RationalInterval := ⟨(-1287243507375593375824413206069863/1267650600228229401496703205376),(-1287239931200621587021121149854261/1267650600228229401496703205376)⟩
def bound126_k001 : RationalInterval := ⟨(-94148307809824910001104573279919/1267650600228229401496703205376),(-94140153373839589297908562126983/1267650600228229401496703205376)⟩
def bound126_k011 : RationalInterval := ⟨(314779402302373366869240750732731/158456325028528675187087900672),(2518244355258763751468740311538853/1267650600228229401496703205376)⟩
def bound126_k111 : RationalInterval := ⟨(-2836759410179180956864117239348627/1267650600228229401496703205376),(-1418377363859641882729206841137283/633825300114114700748351602688)⟩
def bound127_k000 : RationalInterval := ⟨(-1549664785612481842266340951671399/1267650600228229401496703205376),(-1549660837038077552419853882483253/1267650600228229401496703205376)⟩
def bound127_k001 : RationalInterval := ⟨(219119966139742370485420468359505/1267650600228229401496703205376),(219128535654271315871123211163513/1267650600228229401496703205376)⟩
def bound127_k011 : RationalInterval := ⟨(304515279023490297875625826514363/158456325028528675187087900672),(2436131687663362839659597791255717/1267650600228229401496703205376)⟩
def bound127_k111 : RationalInterval := ⟨(-2980594484661320468362097377312147/1267650600228229401496703205376),(-1490294796969682398625388732668035/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state128.MemAt ξ (coverFlow (8/1) y) ∧
    KAMCoreIIJetStep127.output.Mem KAMCoreIIC0.Family.state128.remainderFrame (SourceJet3.actual (8/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable127.weight_k000 KAMCoreIIJetStep127.context.step.inverse)
      (SourceJet3.actual (8/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound127_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable127.weight_k001 KAMCoreIIJetStep127.context.step.inverse)
      (SourceJet3.actual (8/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound127_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable127.weight_k011 KAMCoreIIJetStep127.context.step.inverse)
      (SourceJet3.actual (8/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound127_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable127.weight_k111 KAMCoreIIJetStep127.context.step.inverse)
      (SourceJet3.actual (8/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound127_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace119.actual_bounds hy
  have ht120 : (KAMCoreIIJetStep120.context.step.position.time : ℝ)+(15/2)=(121/16) := by
    change (((1/16) : ℚ) : ℝ)+(15/2)=(121/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable120.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht120] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace119.bound119_k000.add KAMCoreIICubicObservable120.increment_k000 = bound120_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable120.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht120] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace119.bound119_k001.add KAMCoreIICubicObservable120.increment_k001 = bound120_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable120.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht120] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace119.bound119_k011.add KAMCoreIICubicObservable120.increment_k011 = bound120_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable120.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht120] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace119.bound119_k111.add KAMCoreIICubicObservable120.increment_k111 = bound120_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep120.certificate.sound KAMCoreIIJetStep120.context_accepted KAMCoreIIJetStep120.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep120.certificate.context = KAMCoreIIJetStep120.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht120] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht121 : (KAMCoreIIJetStep121.context.step.position.time : ℝ)+(121/16)=(61/8) := by
    change (((1/16) : ℚ) : ℝ)+(121/16)=(61/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable121.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht121] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound120_k000.add KAMCoreIICubicObservable121.increment_k000 = bound121_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable121.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht121] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound120_k001.add KAMCoreIICubicObservable121.increment_k001 = bound121_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable121.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht121] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound120_k011.add KAMCoreIICubicObservable121.increment_k011 = bound121_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable121.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht121] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound120_k111.add KAMCoreIICubicObservable121.increment_k111 = bound121_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep121.certificate.sound KAMCoreIIJetStep121.context_accepted KAMCoreIIJetStep121.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep121.certificate.context = KAMCoreIIJetStep121.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht121] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht122 : (KAMCoreIIJetStep122.context.step.position.time : ℝ)+(61/8)=(123/16) := by
    change (((1/16) : ℚ) : ℝ)+(61/8)=(123/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable122.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht122] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound121_k000.add KAMCoreIICubicObservable122.increment_k000 = bound122_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable122.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht122] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound121_k001.add KAMCoreIICubicObservable122.increment_k001 = bound122_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable122.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht122] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound121_k011.add KAMCoreIICubicObservable122.increment_k011 = bound122_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable122.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht122] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound121_k111.add KAMCoreIICubicObservable122.increment_k111 = bound122_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep122.certificate.sound KAMCoreIIJetStep122.context_accepted KAMCoreIIJetStep122.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep122.certificate.context = KAMCoreIIJetStep122.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht122] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht123 : (KAMCoreIIJetStep123.context.step.position.time : ℝ)+(123/16)=(31/4) := by
    change (((1/16) : ℚ) : ℝ)+(123/16)=(31/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable123.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht123] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound122_k000.add KAMCoreIICubicObservable123.increment_k000 = bound123_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable123.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht123] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound122_k001.add KAMCoreIICubicObservable123.increment_k001 = bound123_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable123.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht123] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound122_k011.add KAMCoreIICubicObservable123.increment_k011 = bound123_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable123.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht123] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound122_k111.add KAMCoreIICubicObservable123.increment_k111 = bound123_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep123.certificate.sound KAMCoreIIJetStep123.context_accepted KAMCoreIIJetStep123.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep123.certificate.context = KAMCoreIIJetStep123.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht123] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht124 : (KAMCoreIIJetStep124.context.step.position.time : ℝ)+(31/4)=(125/16) := by
    change (((1/16) : ℚ) : ℝ)+(31/4)=(125/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable124.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht124] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound123_k000.add KAMCoreIICubicObservable124.increment_k000 = bound124_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable124.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht124] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound123_k001.add KAMCoreIICubicObservable124.increment_k001 = bound124_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable124.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht124] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound123_k011.add KAMCoreIICubicObservable124.increment_k011 = bound124_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable124.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht124] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound123_k111.add KAMCoreIICubicObservable124.increment_k111 = bound124_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep124.certificate.sound KAMCoreIIJetStep124.context_accepted KAMCoreIIJetStep124.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep124.certificate.context = KAMCoreIIJetStep124.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht124] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht125 : (KAMCoreIIJetStep125.context.step.position.time : ℝ)+(125/16)=(63/8) := by
    change (((1/16) : ℚ) : ℝ)+(125/16)=(63/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable125.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht125] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound124_k000.add KAMCoreIICubicObservable125.increment_k000 = bound125_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable125.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht125] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound124_k001.add KAMCoreIICubicObservable125.increment_k001 = bound125_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable125.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht125] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound124_k011.add KAMCoreIICubicObservable125.increment_k011 = bound125_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable125.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht125] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound124_k111.add KAMCoreIICubicObservable125.increment_k111 = bound125_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep125.certificate.sound KAMCoreIIJetStep125.context_accepted KAMCoreIIJetStep125.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep125.certificate.context = KAMCoreIIJetStep125.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht125] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht126 : (KAMCoreIIJetStep126.context.step.position.time : ℝ)+(63/8)=(127/16) := by
    change (((1/16) : ℚ) : ℝ)+(63/8)=(127/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable126.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht126] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound125_k000.add KAMCoreIICubicObservable126.increment_k000 = bound126_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable126.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht126] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound125_k001.add KAMCoreIICubicObservable126.increment_k001 = bound126_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable126.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht126] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound125_k011.add KAMCoreIICubicObservable126.increment_k011 = bound126_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable126.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht126] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound125_k111.add KAMCoreIICubicObservable126.increment_k111 = bound126_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep126.certificate.sound KAMCoreIIJetStep126.context_accepted KAMCoreIIJetStep126.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep126.certificate.context = KAMCoreIIJetStep126.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht126] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht127 : (KAMCoreIIJetStep127.context.step.position.time : ℝ)+(127/16)=(8/1) := by
    change (((1/16) : ℚ) : ℝ)+(127/16)=(8/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable127.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht127] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound126_k000.add KAMCoreIICubicObservable127.increment_k000 = bound127_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable127.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht127] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound126_k001.add KAMCoreIICubicObservable127.increment_k001 = bound127_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable127.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht127] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound126_k011.add KAMCoreIICubicObservable127.increment_k011 = bound127_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable127.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht127] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound126_k111.add KAMCoreIICubicObservable127.increment_k111 = bound127_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep127.certificate.sound KAMCoreIIJetStep127.context_accepted KAMCoreIIJetStep127.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep127.certificate.context = KAMCoreIIJetStep127.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht127] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace127
