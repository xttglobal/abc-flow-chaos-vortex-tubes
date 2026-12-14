/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace55
import ABCFlow.KAMCoreIICubicObservable56
import ABCFlow.KAMCoreIICubicObservable57
import ABCFlow.KAMCoreIICubicObservable58
import ABCFlow.KAMCoreIICubicObservable59
import ABCFlow.KAMCoreIICubicObservable60
import ABCFlow.KAMCoreIICubicObservable61
import ABCFlow.KAMCoreIICubicObservable62
import ABCFlow.KAMCoreIICubicObservable63
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace63
open FramedCubicObservable
def bound56_k000 : RationalInterval := ⟨(3536591845079729873610921917849/1267650600228229401496703205376),(3536597829967757567370645872075/1267650600228229401496703205376)⟩
def bound56_k001 : RationalInterval := ⟨(-256190327529780683093245516689071/1267650600228229401496703205376),(-256190289756728093836520740743303/1267650600228229401496703205376)⟩
def bound56_k011 : RationalInterval := ⟨(118270049813670364581950357435835/158456325028528675187087900672),(946160479069196813875165928643749/1267650600228229401496703205376)⟩
def bound56_k111 : RationalInterval := ⟨(-1245199724711038428813813850471827/1267650600228229401496703205376),(-622599828643036908828807420762243/633825300114114700748351602688)⟩
def bound57_k000 : RationalInterval := ⟨(10766284813862540988606032035225/1267650600228229401496703205376),(10766292435520946970577416101323/1267650600228229401496703205376)⟩
def bound57_k001 : RationalInterval := ⟨(-321661244656584160329225846238895/1267650600228229401496703205376),(-321661197903869846469043610314887/1267650600228229401496703205376)⟩
def bound57_k011 : RationalInterval := ⟨(140388591571481044749822143952315/158456325028528675187087900672),(1123108828892126140722766023777445/1267650600228229401496703205376)⟩
def bound57_k111 : RationalInterval := ⟨(-1424797881334693531231050540154259/1267650600228229401496703205376),(-712398901815560632388531142318211/633825300114114700748351602688)⟩
def bound58_k000 : RationalInterval := ⟨(21240723711934462090831922380185/1267650600228229401496703205376),(21240733420621752005659164024267/1267650600228229401496703205376)⟩
def bound58_k001 : RationalInterval := ⟨(-403952478138256701439672379616943/1267650600228229401496703205376),(-403952420184665550964995120294023/1267650600228229401496703205376)⟩
def bound58_k011 : RationalInterval := ⟨(166775866038409684830921796810171/158456325028528675187087900672),(1334207043689860267291774958984357/1267650600228229401496703205376)⟩
def bound58_k111 : RationalInterval := ⟨(-1632098503357923649640386060516755/1267650600228229401496703205376),(-816049206796633564924091788744835/633825300114114700748351602688)⟩
def bound59_k000 : RationalInterval := ⟨(36124000916774218604885695970713/1267650600228229401496703205376),(36124013265432698983517211729355/1267650600228229401496703205376)⟩
def bound59_k001 : RationalInterval := ⟨(-507284702779328299256860266835631/1267650600228229401496703205376),(-507284630835937427916202114934919/1267650600228229401496703205376)⟩
def bound59_k011 : RationalInterval := ⟨(198179224161320875040751645029819/158456325028528675187087900672),(1585433932002170558238580250008741/1267650600228229401496703205376)⟩
def bound59_k111 : RationalInterval := ⟨(-1870408761206844988219745878572435/1267650600228229401496703205376),(-935204328445562903265933235902595/633825300114114700748351602688)⟩
def bound60_k000 : RationalInterval := ⟨(56891385242302108090813911842201/1267650600228229401496703205376),(56891400896639031986784607280587/1267650600228229401496703205376)⟩
def bound60_k001 : RationalInterval := ⟨(-636718065844426944275437241347759/1267650600228229401496703205376),(-636717976578704060866156337424519/1267650600228229401496703205376)⟩
def bound60_k011 : RationalInterval := ⟨(235418968936741466561414479672763/158456325028528675187087900672),(1883351918540393658722389325798565/1267650600228229401496703205376)⟩
def bound60_k111 : RationalInterval := ⟨(-2142945774394598103757867327585683/1267650600228229401496703205376),(-1071472826320470582445713704409219/633825300114114700748351602688)⟩
def bound61_k000 : RationalInterval := ⟨(85352734003337784173820925099417/1267650600228229401496703205376),(85352753764918368900527339740619/1267650600228229401496703205376)⟩
def bound61_k001 : RationalInterval := ⟨(-798148986867718642733024310832815/1267650600228229401496703205376),(-798148876246939167874648489977991/1267650600228229401496703205376)⟩
def bound61_k011 : RationalInterval := ⟨(279360450432762553804565032662459/158456325028528675187087900672),(2234883804829399553198391109377189/1267650600228229401496703205376)⟩
def bound61_k111 : RationalInterval := ⟨(-2452577582520138950069052421078419/1267650600228229401496703205376),(-1226288719945150871492756469241987/633825300114114700748351602688)⟩
def bound62_k000 : RationalInterval := ⟨(123638895405515042381820479585689/1267650600228229401496703205376),(123638920473190879446637159259595/1267650600228229401496703205376)⟩
def bound62_k001 : RationalInterval := ⟨(-998183950030697934779541321789103/1267650600228229401496703205376),(-998183812908004675585744202754183/1267650600228229401496703205376)⟩
def bound62_k011 : RationalInterval := ⟨(330863937056552999067855100769723/158456325028528675187087900672),(2646911739759865741801750983105701/1267650600228229401496703205376)⟩
def bound62_k111 : RationalInterval := ⟨(-2801461753143147015955418195066259/1267650600228229401496703205376),(-1400730792613998997764379488082051/633825300114114700748351602688)⟩
def bound63_k000 : RationalInterval := ⟨(174127112485935166039648031653273/1267650600228229401496703205376),(174127144387791876413003778891211/1267650600228229401496703205376)⟩
def bound63_k001 : RationalInterval := ⟨(-1243824891806036615427661740486319/1267650600228229401496703205376),(-1243824722328808021202521745123463/1267650600228229401496703205376)⟩
def bound63_k011 : RationalInterval := ⟨(390705699408405441712985110934971/158456325028528675187087900672),(3125645889017080979906657016372389/1267650600228229401496703205376)⟩
def bound63_k111 : RationalInterval := ⟨(-3190572701949474586228613507349907/1267650600228229401496703205376),(-1595286251944232507788020150491267/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state64.MemAt ξ (coverFlow (4/1) y) ∧
    KAMCoreIIJetStep63.output.Mem KAMCoreIIC0.Family.state64.remainderFrame (SourceJet3.actual (4/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable63.weight_k000 KAMCoreIIJetStep63.context.step.inverse)
      (SourceJet3.actual (4/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound63_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable63.weight_k001 KAMCoreIIJetStep63.context.step.inverse)
      (SourceJet3.actual (4/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound63_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable63.weight_k011 KAMCoreIIJetStep63.context.step.inverse)
      (SourceJet3.actual (4/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound63_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable63.weight_k111 KAMCoreIIJetStep63.context.step.inverse)
      (SourceJet3.actual (4/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound63_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace55.actual_bounds hy
  have ht56 : (KAMCoreIIJetStep56.context.step.position.time : ℝ)+(7/2)=(57/16) := by
    change (((1/16) : ℚ) : ℝ)+(7/2)=(57/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable56.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht56] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace55.bound55_k000.add KAMCoreIICubicObservable56.increment_k000 = bound56_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable56.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht56] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace55.bound55_k001.add KAMCoreIICubicObservable56.increment_k001 = bound56_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable56.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht56] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace55.bound55_k011.add KAMCoreIICubicObservable56.increment_k011 = bound56_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable56.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht56] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace55.bound55_k111.add KAMCoreIICubicObservable56.increment_k111 = bound56_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep56.certificate.sound KAMCoreIIJetStep56.context_accepted KAMCoreIIJetStep56.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep56.certificate.context = KAMCoreIIJetStep56.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht56] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht57 : (KAMCoreIIJetStep57.context.step.position.time : ℝ)+(57/16)=(29/8) := by
    change (((1/16) : ℚ) : ℝ)+(57/16)=(29/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable57.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht57] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound56_k000.add KAMCoreIICubicObservable57.increment_k000 = bound57_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable57.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht57] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound56_k001.add KAMCoreIICubicObservable57.increment_k001 = bound57_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable57.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht57] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound56_k011.add KAMCoreIICubicObservable57.increment_k011 = bound57_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable57.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht57] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound56_k111.add KAMCoreIICubicObservable57.increment_k111 = bound57_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep57.certificate.sound KAMCoreIIJetStep57.context_accepted KAMCoreIIJetStep57.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep57.certificate.context = KAMCoreIIJetStep57.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht57] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht58 : (KAMCoreIIJetStep58.context.step.position.time : ℝ)+(29/8)=(59/16) := by
    change (((1/16) : ℚ) : ℝ)+(29/8)=(59/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable58.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht58] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound57_k000.add KAMCoreIICubicObservable58.increment_k000 = bound58_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable58.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht58] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound57_k001.add KAMCoreIICubicObservable58.increment_k001 = bound58_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable58.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht58] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound57_k011.add KAMCoreIICubicObservable58.increment_k011 = bound58_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable58.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht58] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound57_k111.add KAMCoreIICubicObservable58.increment_k111 = bound58_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep58.certificate.sound KAMCoreIIJetStep58.context_accepted KAMCoreIIJetStep58.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep58.certificate.context = KAMCoreIIJetStep58.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht58] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht59 : (KAMCoreIIJetStep59.context.step.position.time : ℝ)+(59/16)=(15/4) := by
    change (((1/16) : ℚ) : ℝ)+(59/16)=(15/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable59.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht59] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound58_k000.add KAMCoreIICubicObservable59.increment_k000 = bound59_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable59.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht59] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound58_k001.add KAMCoreIICubicObservable59.increment_k001 = bound59_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable59.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht59] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound58_k011.add KAMCoreIICubicObservable59.increment_k011 = bound59_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable59.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht59] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound58_k111.add KAMCoreIICubicObservable59.increment_k111 = bound59_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep59.certificate.sound KAMCoreIIJetStep59.context_accepted KAMCoreIIJetStep59.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep59.certificate.context = KAMCoreIIJetStep59.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht59] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht60 : (KAMCoreIIJetStep60.context.step.position.time : ℝ)+(15/4)=(61/16) := by
    change (((1/16) : ℚ) : ℝ)+(15/4)=(61/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable60.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht60] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound59_k000.add KAMCoreIICubicObservable60.increment_k000 = bound60_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable60.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht60] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound59_k001.add KAMCoreIICubicObservable60.increment_k001 = bound60_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable60.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht60] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound59_k011.add KAMCoreIICubicObservable60.increment_k011 = bound60_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable60.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht60] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound59_k111.add KAMCoreIICubicObservable60.increment_k111 = bound60_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep60.certificate.sound KAMCoreIIJetStep60.context_accepted KAMCoreIIJetStep60.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep60.certificate.context = KAMCoreIIJetStep60.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht60] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht61 : (KAMCoreIIJetStep61.context.step.position.time : ℝ)+(61/16)=(31/8) := by
    change (((1/16) : ℚ) : ℝ)+(61/16)=(31/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable61.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht61] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound60_k000.add KAMCoreIICubicObservable61.increment_k000 = bound61_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable61.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht61] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound60_k001.add KAMCoreIICubicObservable61.increment_k001 = bound61_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable61.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht61] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound60_k011.add KAMCoreIICubicObservable61.increment_k011 = bound61_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable61.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht61] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound60_k111.add KAMCoreIICubicObservable61.increment_k111 = bound61_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep61.certificate.sound KAMCoreIIJetStep61.context_accepted KAMCoreIIJetStep61.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep61.certificate.context = KAMCoreIIJetStep61.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht61] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht62 : (KAMCoreIIJetStep62.context.step.position.time : ℝ)+(31/8)=(63/16) := by
    change (((1/16) : ℚ) : ℝ)+(31/8)=(63/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable62.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht62] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound61_k000.add KAMCoreIICubicObservable62.increment_k000 = bound62_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable62.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht62] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound61_k001.add KAMCoreIICubicObservable62.increment_k001 = bound62_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable62.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht62] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound61_k011.add KAMCoreIICubicObservable62.increment_k011 = bound62_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable62.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht62] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound61_k111.add KAMCoreIICubicObservable62.increment_k111 = bound62_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep62.certificate.sound KAMCoreIIJetStep62.context_accepted KAMCoreIIJetStep62.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep62.certificate.context = KAMCoreIIJetStep62.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht62] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht63 : (KAMCoreIIJetStep63.context.step.position.time : ℝ)+(63/16)=(4/1) := by
    change (((1/16) : ℚ) : ℝ)+(63/16)=(4/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable63.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht63] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound62_k000.add KAMCoreIICubicObservable63.increment_k000 = bound63_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable63.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht63] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound62_k001.add KAMCoreIICubicObservable63.increment_k001 = bound63_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable63.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht63] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound62_k011.add KAMCoreIICubicObservable63.increment_k011 = bound63_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable63.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht63] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound62_k111.add KAMCoreIICubicObservable63.increment_k111 = bound63_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep63.certificate.sound KAMCoreIIJetStep63.context_accepted KAMCoreIIJetStep63.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep63.certificate.context = KAMCoreIIJetStep63.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht63] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace63
