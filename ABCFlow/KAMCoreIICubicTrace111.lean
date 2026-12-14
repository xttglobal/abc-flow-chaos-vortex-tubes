/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace103
import ABCFlow.KAMCoreIICubicObservable104
import ABCFlow.KAMCoreIICubicObservable105
import ABCFlow.KAMCoreIICubicObservable106
import ABCFlow.KAMCoreIICubicObservable107
import ABCFlow.KAMCoreIICubicObservable108
import ABCFlow.KAMCoreIICubicObservable109
import ABCFlow.KAMCoreIICubicObservable110
import ABCFlow.KAMCoreIICubicObservable111
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace111
open FramedCubicObservable
def bound104_k000 : RationalInterval := ⟨(-56160521015559592852922293371495/1267650600228229401496703205376),(-56159255858903701677587174384181/1267650600228229401496703205376)⟩
def bound104_k001 : RationalInterval := ⟨(-651061097098180874893088680423087/1267650600228229401496703205376),(-651056337984241728393730824988807/1267650600228229401496703205376)⟩
def bound104_k011 : RationalInterval := ⟨(138355577635191926644704855913915/158456325028528675187087900672),(1106850491291529169215020253338789/1267650600228229401496703205376)⟩
def bound104_k111 : RationalInterval := ⟨(-746523486129091809143781950651795/1267650600228229401496703205376),(-373260301505682996572032241817731/633825300114114700748351602688)⟩
def bound105_k000 : RationalInterval := ⟨(-49870945328747435169818862764647/1267650600228229401496703205376),(-49869653748036854708172035580469/1267650600228229401496703205376)⟩
def bound105_k001 : RationalInterval := ⟨(-668276559485243927813805721890479/1267650600228229401496703205376),(-668271742262381142497148100012167/1267650600228229401496703205376)⟩
def bound105_k011 : RationalInterval := ⟨(141578222558215521270597597984187/158456325028528675187087900672),(1132631720405133406627655791434917/1267650600228229401496703205376)⟩
def bound105_k111 : RationalInterval := ⟨(-763700368216797170781810336890259/1267650600228229401496703205376),(-381848722687928639070981423683715/633825300114114700748351602688)⟩
def bound106_k000 : RationalInterval := ⟨(-42312814994573474291651288842855/1267650600228229401496703205376),(-42311495763857193070534269461045/1267650600228229401496703205376)⟩
def bound106_k001 : RationalInterval := ⟨(-694116656584999385860319950515887/1267650600228229401496703205376),(-694111777903732724406000052201607/1267650600228229401496703205376)⟩
def bound106_k011 : RationalInterval := ⟨(146516944593612731352449695806907/158456325028528675187087900672),(1172141564680835333018191317195941/1267650600228229401496703205376)⟩
def bound106_k111 : RationalInterval := ⟨(-790190318961415086430893703593363/1267650600228229401496703205376),(-395093678301916184487167088973955/633825300114114700748351602688)⟩
def bound107_k000 : RationalInterval := ⟨(-34159289772737424186406713246311/1267650600228229401496703205376),(-34157941331677995065518761828917/1267650600228229401496703205376)⟩
def bound107_k001 : RationalInterval := ⟨(-727060751272879236330378740215471/1267650600228229401496703205376),(-727055806154830231163277946513543/1267650600228229401496703205376)⟩
def bound107_k011 : RationalInterval := ⟨(152971098122272125925283125196219/158456325028528675187087900672),(1223774861360782682837246346812581/1267650600228229401496703205376)⟩
def bound107_k111 : RationalInterval := ⟨(-825314618975848415385324704660883/1267650600228229401496703205376),(-412655808080407933461386936768643/633825300114114700748351602688)⟩
def bound108_k000 : RationalInterval := ⟨(-26114713197520442972851584451175/1267650600228229401496703205376),(-26113333628328635523585124721205/1267650600228229401496703205376)⟩
def bound108_k001 : RationalInterval := ⟨(-765627127597741093635973140295343/1267650600228229401496703205376),(-765622109322134842326700279588999/1267650600228229401496703205376)⟩
def bound108_k011 : RationalInterval := ⟨(160758002811701342449753146455483/158456325028528675187087900672),(1286070170101728556342107344755877/1267650600228229401496703205376)⟩
def bound108_k111 : RationalInterval := ⟨(-868534358523224202060193858485651/1267650600228229401496703205376),(-434265656559217126204185581508739/633825300114114700748351602688)⟩
def bound109_k000 : RationalInterval := ⟨(-18929908370524122032982505898599/1267650600228229401496703205376),(-18928495305360878974419603415605/1267650600228229401496703205376)⟩
def bound109_k001 : RationalInterval := ⟨(-808343094479724252655028922068655/1267650600228229401496703205376),(-808337995454187571584957970507911/1267650600228229401496703205376)⟩
def bound109_k011 : RationalInterval := ⟨(169709359195109079282321147491771/158456325028528675187087900672),(1357681098361899784634294589217957/1267650600228229401496703205376)⟩
def bound109_k111 : RationalInterval := ⟨(-919439147233354409555313376001427/1267650600228229401496703205376),(-459718028366025091750106337958019/633825300114114700748351602688)⟩
def bound110_k000 : RationalInterval := ⟨(-13418396978152887435491609494119/1267650600228229401496703205376),(-13416947765340253346050065949237/1267650600228229401496703205376)⟩
def bound110_k001 : RationalInterval := ⟨(-853713143448988483251208683630255/1267650600228229401496703205376),(-853707955821790425889871142185095/1267650600228229401496703205376)⟩
def bound110_k011 : RationalInterval := ⟨(179667476765456330224029173216699/158456325028528675187087900672),(1437346124474010613893222400810149/1267650600228229401496703205376)⟩
def bound110_k111 : RationalInterval := ⟨(-977735597884110498173591168646547/1267650600228229401496703205376),(-488866229885867803261270501939331/633825300114114700748351602688)⟩
def bound111_k000 : RationalInterval := ⟨(-10473452082496041070816566526567/1267650600228229401496703205376),(-10471962680978425777735140762165/1267650600228229401496703205376)⟩
def bound111_k001 : RationalInterval := ⟨(-900185214002506387187634182925999/1267650600228229401496703205376),(-900179928223398611694120988960903/1267650600228229401496703205376)⟩
def bound111_k011 : RationalInterval := ⟨(190481294507985430495425473476027/158456325028528675187087900672),(1523856760742061230289751319272613/1267650600228229401496703205376)⟩
def bound111_k111 : RationalInterval := ⟨(-1043235301179677778796811979226515/1267650600228229401496703205376),(-521616056332529417260666957650051/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state112.MemAt ξ (coverFlow (7/1) y) ∧
    KAMCoreIIJetStep111.output.Mem KAMCoreIIC0.Family.state112.remainderFrame (SourceJet3.actual (7/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable111.weight_k000 KAMCoreIIJetStep111.context.step.inverse)
      (SourceJet3.actual (7/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound111_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable111.weight_k001 KAMCoreIIJetStep111.context.step.inverse)
      (SourceJet3.actual (7/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound111_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable111.weight_k011 KAMCoreIIJetStep111.context.step.inverse)
      (SourceJet3.actual (7/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound111_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable111.weight_k111 KAMCoreIIJetStep111.context.step.inverse)
      (SourceJet3.actual (7/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound111_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace103.actual_bounds hy
  have ht104 : (KAMCoreIIJetStep104.context.step.position.time : ℝ)+(13/2)=(105/16) := by
    change (((1/16) : ℚ) : ℝ)+(13/2)=(105/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable104.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht104] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace103.bound103_k000.add KAMCoreIICubicObservable104.increment_k000 = bound104_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable104.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht104] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace103.bound103_k001.add KAMCoreIICubicObservable104.increment_k001 = bound104_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable104.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht104] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace103.bound103_k011.add KAMCoreIICubicObservable104.increment_k011 = bound104_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable104.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht104] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace103.bound103_k111.add KAMCoreIICubicObservable104.increment_k111 = bound104_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep104.certificate.sound KAMCoreIIJetStep104.context_accepted KAMCoreIIJetStep104.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep104.certificate.context = KAMCoreIIJetStep104.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht104] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht105 : (KAMCoreIIJetStep105.context.step.position.time : ℝ)+(105/16)=(53/8) := by
    change (((1/16) : ℚ) : ℝ)+(105/16)=(53/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable105.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht105] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound104_k000.add KAMCoreIICubicObservable105.increment_k000 = bound105_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable105.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht105] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound104_k001.add KAMCoreIICubicObservable105.increment_k001 = bound105_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable105.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht105] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound104_k011.add KAMCoreIICubicObservable105.increment_k011 = bound105_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable105.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht105] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound104_k111.add KAMCoreIICubicObservable105.increment_k111 = bound105_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep105.certificate.sound KAMCoreIIJetStep105.context_accepted KAMCoreIIJetStep105.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep105.certificate.context = KAMCoreIIJetStep105.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht105] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht106 : (KAMCoreIIJetStep106.context.step.position.time : ℝ)+(53/8)=(107/16) := by
    change (((1/16) : ℚ) : ℝ)+(53/8)=(107/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable106.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht106] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound105_k000.add KAMCoreIICubicObservable106.increment_k000 = bound106_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable106.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht106] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound105_k001.add KAMCoreIICubicObservable106.increment_k001 = bound106_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable106.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht106] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound105_k011.add KAMCoreIICubicObservable106.increment_k011 = bound106_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable106.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht106] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound105_k111.add KAMCoreIICubicObservable106.increment_k111 = bound106_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep106.certificate.sound KAMCoreIIJetStep106.context_accepted KAMCoreIIJetStep106.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep106.certificate.context = KAMCoreIIJetStep106.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht106] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht107 : (KAMCoreIIJetStep107.context.step.position.time : ℝ)+(107/16)=(27/4) := by
    change (((1/16) : ℚ) : ℝ)+(107/16)=(27/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable107.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht107] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound106_k000.add KAMCoreIICubicObservable107.increment_k000 = bound107_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable107.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht107] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound106_k001.add KAMCoreIICubicObservable107.increment_k001 = bound107_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable107.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht107] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound106_k011.add KAMCoreIICubicObservable107.increment_k011 = bound107_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable107.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht107] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound106_k111.add KAMCoreIICubicObservable107.increment_k111 = bound107_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep107.certificate.sound KAMCoreIIJetStep107.context_accepted KAMCoreIIJetStep107.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep107.certificate.context = KAMCoreIIJetStep107.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht107] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht108 : (KAMCoreIIJetStep108.context.step.position.time : ℝ)+(27/4)=(109/16) := by
    change (((1/16) : ℚ) : ℝ)+(27/4)=(109/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable108.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht108] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound107_k000.add KAMCoreIICubicObservable108.increment_k000 = bound108_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable108.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht108] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound107_k001.add KAMCoreIICubicObservable108.increment_k001 = bound108_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable108.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht108] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound107_k011.add KAMCoreIICubicObservable108.increment_k011 = bound108_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable108.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht108] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound107_k111.add KAMCoreIICubicObservable108.increment_k111 = bound108_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep108.certificate.sound KAMCoreIIJetStep108.context_accepted KAMCoreIIJetStep108.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep108.certificate.context = KAMCoreIIJetStep108.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht108] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht109 : (KAMCoreIIJetStep109.context.step.position.time : ℝ)+(109/16)=(55/8) := by
    change (((1/16) : ℚ) : ℝ)+(109/16)=(55/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable109.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht109] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound108_k000.add KAMCoreIICubicObservable109.increment_k000 = bound109_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable109.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht109] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound108_k001.add KAMCoreIICubicObservable109.increment_k001 = bound109_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable109.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht109] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound108_k011.add KAMCoreIICubicObservable109.increment_k011 = bound109_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable109.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht109] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound108_k111.add KAMCoreIICubicObservable109.increment_k111 = bound109_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep109.certificate.sound KAMCoreIIJetStep109.context_accepted KAMCoreIIJetStep109.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep109.certificate.context = KAMCoreIIJetStep109.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht109] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht110 : (KAMCoreIIJetStep110.context.step.position.time : ℝ)+(55/8)=(111/16) := by
    change (((1/16) : ℚ) : ℝ)+(55/8)=(111/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable110.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht110] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound109_k000.add KAMCoreIICubicObservable110.increment_k000 = bound110_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable110.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht110] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound109_k001.add KAMCoreIICubicObservable110.increment_k001 = bound110_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable110.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht110] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound109_k011.add KAMCoreIICubicObservable110.increment_k011 = bound110_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable110.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht110] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound109_k111.add KAMCoreIICubicObservable110.increment_k111 = bound110_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep110.certificate.sound KAMCoreIIJetStep110.context_accepted KAMCoreIIJetStep110.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep110.certificate.context = KAMCoreIIJetStep110.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht110] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht111 : (KAMCoreIIJetStep111.context.step.position.time : ℝ)+(111/16)=(7/1) := by
    change (((1/16) : ℚ) : ℝ)+(111/16)=(7/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable111.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht111] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound110_k000.add KAMCoreIICubicObservable111.increment_k000 = bound111_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable111.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht111] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound110_k001.add KAMCoreIICubicObservable111.increment_k001 = bound111_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable111.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht111] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound110_k011.add KAMCoreIICubicObservable111.increment_k011 = bound111_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable111.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht111] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound110_k111.add KAMCoreIICubicObservable111.increment_k111 = bound111_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep111.certificate.sound KAMCoreIIJetStep111.context_accepted KAMCoreIIJetStep111.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep111.certificate.context = KAMCoreIIJetStep111.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht111] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace111
