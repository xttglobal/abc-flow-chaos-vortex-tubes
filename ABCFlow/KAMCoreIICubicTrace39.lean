/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace31
import ABCFlow.KAMCoreIICubicObservable32
import ABCFlow.KAMCoreIICubicObservable33
import ABCFlow.KAMCoreIICubicObservable34
import ABCFlow.KAMCoreIICubicObservable35
import ABCFlow.KAMCoreIICubicObservable36
import ABCFlow.KAMCoreIICubicObservable37
import ABCFlow.KAMCoreIICubicObservable38
import ABCFlow.KAMCoreIICubicObservable39
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace39
open FramedCubicObservable
def bound32_k000 : RationalInterval := ⟨(-4359510365901781944641019789927/1267650600228229401496703205376),(-4359510191837288718786243715637/1267650600228229401496703205376)⟩
def bound32_k001 : RationalInterval := ⟨(6126090941892712262254722175313/1267650600228229401496703205376),(6126092578504613355888623359865/1267650600228229401496703205376)⟩
def bound32_k011 : RationalInterval := ⟨(4877960039607208920497586369979/158456325028528675187087900672),(39023686240442164571309428726949/1267650600228229401496703205376)⟩
def bound32_k111 : RationalInterval := ⟨(-143325325705781830265281629289875/1267650600228229401496703205376),(-71662658555133611340481826183299/633825300114114700748351602688)⟩
def bound33_k000 : RationalInterval := ⟨(-4577366685020998569020810936935/1267650600228229401496703205376),(-4577366498959204166227185230389/1267650600228229401496703205376)⟩
def bound33_k001 : RationalInterval := ⟨(5819841752907214951485310914897/1267650600228229401496703205376),(5819843498292648318756796897145/1267650600228229401496703205376)⟩
def bound33_k011 : RationalInterval := ⟨(5308963520297837576655687316923/158456325028528675187087900672),(42471714447361968654636489399461/1267650600228229401496703205376)⟩
def bound33_k111 : RationalInterval := ⟨(-150594837910733739909145129024915/1267650600228229401496703205376),(-75297414425326435404005991831683/633825300114114700748351602688)⟩
def bound34_k000 : RationalInterval := ⟨(-4797893864917833415373551387239/1267650600228229401496703205376),(-4797893665166249066878224687669/1267650600228229401496703205376)⟩
def bound34_k001 : RationalInterval := ⟨(5389354263966364152918120223057/1267650600228229401496703205376),(5389356130981557491698141632377/1267650600228229401496703205376)⟩
def bound34_k011 : RationalInterval := ⟨(5804638003816066121974950852027/158456325028528675187087900672),(46437110709013741597562752752805/1267650600228229401496703205376)⟩
def bound34_k111 : RationalInterval := ⟨(-158627264062169702433337914588563/1267650600228229401496703205376),(-79313627256204817801021629978755/633825300114114700748351602688)⟩
def bound35_k000 : RationalInterval := ⟨(-5022617197924258923069773791847/1267650600228229401496703205376),(-5022616982403014234561994154549/1267650600228229401496703205376)⟩
def bound35_k001 : RationalInterval := ⟨(4818403795124469031001111286097/1267650600228229401496703205376),(4818405799041020591311963166585/1267650600228229401496703205376)⟩
def bound35_k011 : RationalInterval := ⟨(6375107598147526502489336247739/158456325028528675187087900672),(51000867894389981233768225070245/1267650600228229401496703205376)⟩
def bound35_k111 : RationalInterval := ⟨(-167520425380355643816673532607891/1267650600228229401496703205376),(-83760207655629889696107721971843/633825300114114700748351602688)⟩
def bound36_k000 : RationalInterval := ⟨(-5253151466830035096201789260391/1267650600228229401496703205376),(-5253151233074183890832117850677/1267650600228229401496703205376)⟩
def bound36_k001 : RationalInterval := ⟨(4085852208051239153412607201617/1267650600228229401496703205376),(4085854366634516399741194606457/1267650600228229401496703205376)⟩
def bound36_k011 : RationalInterval := ⟨(7032728798717047212899971036603/158456325028528675187087900672),(56261837972323034572073996410021/1267650600228229401496703205376)⟩
def bound36_k111 : RationalInterval := ⟨(-177392798966142620869438896766355/1267650600228229401496703205376),(-88696394171812417284057971611779/633825300114114700748351602688)⟩
def bound37_k000 : RationalInterval := ⟨(-5491155684970632859900295070311/1267650600228229401496703205376),(-5491155430047142829948913181237/1267650600228229401496703205376)⟩
def bound37_k001 : RationalInterval := ⟨(3164493610358883381679775437137/1267650600228229401496703205376),(3164495944390296434564515108729/1267650600228229401496703205376)⟩
def bound37_k011 : RationalInterval := ⟨(7792549494388039821095101724091/158456325028528675187087900672),(62340404060245729871660792700069/1267650600228229401496703205376)⟩
def bound37_k111 : RationalInterval := ⟨(-188387772250420123422431187467667/1267650600228229401496703205376),(-94193880517528708657858421774467/633825300114114700748351602688)⟩
def bound38_k000 : RationalInterval := ⟨(-5738267404667986652318013932135/1267650600228229401496703205376),(-5738267125067364737761679368757/1267650600228229401496703205376)⟩
def bound38_k001 : RationalInterval := ⟨(2019651703783709892615590793553/1267650600228229401496703205376),(2019654237709806335740066011001/1267650600228229401496703205376)⟩
def bound38_k011 : RationalInterval := ⟨(8672850788045154509726230967739/158456325028528675187087900672),(69382814989105110784186972658853/1267650600228229401496703205376)⟩
def bound38_k111 : RationalInterval := ⟨(-200678458498127914704870570884499/1267650600228229401496703205376),(-100339223322089640509496394832003/633825300114114700748351602688)⟩
def bound39_k000 : RationalInterval := ⟨(-5996004668321630592525143458407/1267650600228229401496703205376),(-5996004359825337008007403135541/1267650600228229401496703205376)⟩
def bound39_k001 : RationalInterval := ⟨(607457240062304134186174402897/1267650600228229401496703205376),(607460002832942948228312733561/1267650600228229401496703205376)⟩
def bound39_k011 : RationalInterval := ⟨(9695789652272656855754550736315/158456325028528675187087900672),(77566326549267913014571834563749/1267650600228229401496703205376)⟩
def bound39_k111 : RationalInterval := ⟨(-214473177171467607035064659901843/1267650600228229401496703205376),(-107236582312719320438885174270083/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state40.MemAt ξ (coverFlow (5/2) y) ∧
    KAMCoreIIJetStep39.output.Mem KAMCoreIIC0.Family.state40.remainderFrame (SourceJet3.actual (5/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable39.weight_k000 KAMCoreIIJetStep39.context.step.inverse)
      (SourceJet3.actual (5/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound39_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable39.weight_k001 KAMCoreIIJetStep39.context.step.inverse)
      (SourceJet3.actual (5/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound39_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable39.weight_k011 KAMCoreIIJetStep39.context.step.inverse)
      (SourceJet3.actual (5/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound39_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable39.weight_k111 KAMCoreIIJetStep39.context.step.inverse)
      (SourceJet3.actual (5/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound39_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace31.actual_bounds hy
  have ht32 : (KAMCoreIIJetStep32.context.step.position.time : ℝ)+(2/1)=(33/16) := by
    change (((1/16) : ℚ) : ℝ)+(2/1)=(33/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable32.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht32] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace31.bound31_k000.add KAMCoreIICubicObservable32.increment_k000 = bound32_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable32.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht32] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace31.bound31_k001.add KAMCoreIICubicObservable32.increment_k001 = bound32_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable32.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht32] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace31.bound31_k011.add KAMCoreIICubicObservable32.increment_k011 = bound32_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable32.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht32] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace31.bound31_k111.add KAMCoreIICubicObservable32.increment_k111 = bound32_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep32.certificate.sound KAMCoreIIJetStep32.context_accepted KAMCoreIIJetStep32.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep32.certificate.context = KAMCoreIIJetStep32.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht32] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht33 : (KAMCoreIIJetStep33.context.step.position.time : ℝ)+(33/16)=(17/8) := by
    change (((1/16) : ℚ) : ℝ)+(33/16)=(17/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable33.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht33] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound32_k000.add KAMCoreIICubicObservable33.increment_k000 = bound33_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable33.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht33] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound32_k001.add KAMCoreIICubicObservable33.increment_k001 = bound33_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable33.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht33] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound32_k011.add KAMCoreIICubicObservable33.increment_k011 = bound33_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable33.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht33] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound32_k111.add KAMCoreIICubicObservable33.increment_k111 = bound33_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep33.certificate.sound KAMCoreIIJetStep33.context_accepted KAMCoreIIJetStep33.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep33.certificate.context = KAMCoreIIJetStep33.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht33] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht34 : (KAMCoreIIJetStep34.context.step.position.time : ℝ)+(17/8)=(35/16) := by
    change (((1/16) : ℚ) : ℝ)+(17/8)=(35/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable34.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht34] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound33_k000.add KAMCoreIICubicObservable34.increment_k000 = bound34_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable34.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht34] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound33_k001.add KAMCoreIICubicObservable34.increment_k001 = bound34_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable34.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht34] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound33_k011.add KAMCoreIICubicObservable34.increment_k011 = bound34_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable34.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht34] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound33_k111.add KAMCoreIICubicObservable34.increment_k111 = bound34_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep34.certificate.sound KAMCoreIIJetStep34.context_accepted KAMCoreIIJetStep34.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep34.certificate.context = KAMCoreIIJetStep34.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht34] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht35 : (KAMCoreIIJetStep35.context.step.position.time : ℝ)+(35/16)=(9/4) := by
    change (((1/16) : ℚ) : ℝ)+(35/16)=(9/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable35.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht35] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound34_k000.add KAMCoreIICubicObservable35.increment_k000 = bound35_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable35.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht35] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound34_k001.add KAMCoreIICubicObservable35.increment_k001 = bound35_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable35.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht35] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound34_k011.add KAMCoreIICubicObservable35.increment_k011 = bound35_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable35.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht35] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound34_k111.add KAMCoreIICubicObservable35.increment_k111 = bound35_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep35.certificate.sound KAMCoreIIJetStep35.context_accepted KAMCoreIIJetStep35.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep35.certificate.context = KAMCoreIIJetStep35.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht35] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht36 : (KAMCoreIIJetStep36.context.step.position.time : ℝ)+(9/4)=(37/16) := by
    change (((1/16) : ℚ) : ℝ)+(9/4)=(37/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable36.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht36] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound35_k000.add KAMCoreIICubicObservable36.increment_k000 = bound36_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable36.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht36] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound35_k001.add KAMCoreIICubicObservable36.increment_k001 = bound36_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable36.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht36] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound35_k011.add KAMCoreIICubicObservable36.increment_k011 = bound36_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable36.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht36] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound35_k111.add KAMCoreIICubicObservable36.increment_k111 = bound36_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep36.certificate.sound KAMCoreIIJetStep36.context_accepted KAMCoreIIJetStep36.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep36.certificate.context = KAMCoreIIJetStep36.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht36] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht37 : (KAMCoreIIJetStep37.context.step.position.time : ℝ)+(37/16)=(19/8) := by
    change (((1/16) : ℚ) : ℝ)+(37/16)=(19/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable37.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht37] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound36_k000.add KAMCoreIICubicObservable37.increment_k000 = bound37_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable37.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht37] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound36_k001.add KAMCoreIICubicObservable37.increment_k001 = bound37_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable37.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht37] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound36_k011.add KAMCoreIICubicObservable37.increment_k011 = bound37_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable37.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht37] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound36_k111.add KAMCoreIICubicObservable37.increment_k111 = bound37_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep37.certificate.sound KAMCoreIIJetStep37.context_accepted KAMCoreIIJetStep37.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep37.certificate.context = KAMCoreIIJetStep37.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht37] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht38 : (KAMCoreIIJetStep38.context.step.position.time : ℝ)+(19/8)=(39/16) := by
    change (((1/16) : ℚ) : ℝ)+(19/8)=(39/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable38.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht38] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound37_k000.add KAMCoreIICubicObservable38.increment_k000 = bound38_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable38.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht38] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound37_k001.add KAMCoreIICubicObservable38.increment_k001 = bound38_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable38.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht38] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound37_k011.add KAMCoreIICubicObservable38.increment_k011 = bound38_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable38.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht38] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound37_k111.add KAMCoreIICubicObservable38.increment_k111 = bound38_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep38.certificate.sound KAMCoreIIJetStep38.context_accepted KAMCoreIIJetStep38.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep38.certificate.context = KAMCoreIIJetStep38.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht38] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht39 : (KAMCoreIIJetStep39.context.step.position.time : ℝ)+(39/16)=(5/2) := by
    change (((1/16) : ℚ) : ℝ)+(39/16)=(5/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable39.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht39] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound38_k000.add KAMCoreIICubicObservable39.increment_k000 = bound39_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable39.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht39] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound38_k001.add KAMCoreIICubicObservable39.increment_k001 = bound39_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable39.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht39] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound38_k011.add KAMCoreIICubicObservable39.increment_k011 = bound39_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable39.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht39] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound38_k111.add KAMCoreIICubicObservable39.increment_k111 = bound39_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep39.certificate.sound KAMCoreIIJetStep39.context_accepted KAMCoreIIJetStep39.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep39.certificate.context = KAMCoreIIJetStep39.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht39] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace39
