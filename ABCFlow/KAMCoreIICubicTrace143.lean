/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace135
import ABCFlow.KAMCoreIICubicObservable136
import ABCFlow.KAMCoreIICubicObservable137
import ABCFlow.KAMCoreIICubicObservable138
import ABCFlow.KAMCoreIICubicObservable139
import ABCFlow.KAMCoreIICubicObservable140
import ABCFlow.KAMCoreIICubicObservable141
import ABCFlow.KAMCoreIICubicObservable142
import ABCFlow.KAMCoreIICubicObservable143
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace143
open FramedCubicObservable
def bound136_k000 : RationalInterval := ⟨(-4558799693020628650449214425612903/1267650600228229401496703205376),(-4558788709475662768248161186996789/1267650600228229401496703205376)⟩
def bound136_k001 : RationalInterval := ⟨(4784862773033307948691567590658385/1267650600228229401496703205376),(4784881883522871375293825208162169/1267650600228229401496703205376)⟩
def bound136_k011 : RationalInterval := ⟨(-44208711857502813557195862772293/158456325028528675187087900672),(-353653836814836608123861284660059/1267650600228229401496703205376)⟩
def bound136_k111 : RationalInterval := ⟨(-3167311359889002293346436322852243/1267650600228229401496703205376),(-1583651819674457404860201265584259/633825300114114700748351602688)⟩
def bound137_k000 : RationalInterval := ⟨(-4775549829936021997821934917993063/1267650600228229401496703205376),(-4775537749781004805383368419959349/1267650600228229401496703205376)⟩
def bound137_k001 : RationalInterval := ⟨(5247162930185811996488399563411793/1267650600228229401496703205376),(5247183998137715112669654517684089/1267650600228229401496703205376)⟩
def bound137_k011 : RationalInterval := ⟨(-100473523129733180523053264996933/158456325028528675187087900672),(-803771019882849417636601703408475/1267650600228229401496703205376)⟩
def bound137_k111 : RationalInterval := ⟨(-2987633822525218300744046388084115/1267650600228229401496703205376),(-1493812776604602374868065390483587/633825300114114700748351602688)⟩
def bound138_k000 : RationalInterval := ⟨(-4919424778372144319657376671416935/1267650600228229401496703205376),(-4919411555875510470331980064875061/1267650600228229401496703205376)⟩
def bound138_k001 : RationalInterval := ⟨(5624152838928044001286100123537745/1267650600228229401496703205376),(5624175985250949717655526186817401/1267650600228229401496703205376)⟩
def bound138_k011 : RationalInterval := ⟨(-154048996902287533678670137068101/158456325028528675187087900672),(-1232373378022106267139888367248219/1267650600228229401496703205376)⟩
def bound138_k111 : RationalInterval := ⟨(-2769325132727478333551986869173651/1267650600228229401496703205376),(-1384658111821720510049855360784515/633825300114114700748351602688)⟩
def bound139_k000 : RationalInterval := ⟨(-4981339875100509567763869431317095/1267650600228229401496703205376),(-4981325500282037867939646928708149/1267650600228229401496703205376)⟩
def bound139_k001 : RationalInterval := ⟨(5896777645167633371662547474862417/1267650600228229401496703205376),(5896802931139771603303867305564025/1267650600228229401496703205376)⟩
def bound139_k011 : RationalInterval := ⟨(-202612540769683048010165163199045/158456325028528675187087900672),(-1620880207602420658537897427706715/1267650600228229401496703205376)⟩
def bound139_k111 : RationalInterval := ⟨(-2520216721720359670532473080413587/1267650600228229401496703205376),(-1260103550026800302149081149790339/633825300114114700748351602688)⟩
def bound140_k000 : RationalInterval := ⟨(-4956792922633071284735149830652519/1267650600228229401496703205376),(-4956777383139247011880892716933685/1267650600228229401496703205376)⟩
def bound140_k001 : RationalInterval := ⟨(6051572632236629574905604640756049/1267650600228229401496703205376),(6051600056173003236992902169761657/1267650600228229401496703205376)⟩
def bound140_k011 : RationalInterval := ⟨(-244062995926394927600265537587781/158456325028528675187087900672),(-1952482280483127332948022472450907/1267650600228229401496703205376)⟩
def bound140_k111 : RationalInterval := ⟨(-2250237044421554490146310897696147/1267650600228229401496703205376),(-1125113331096067496753546091878531/633825300114114700748351602688)⟩
def bound141_k000 : RationalInterval := ⟨(-4846427802172512251049104108765799/1267650600228229401496703205376),(-4846411087138649326372169331892789/1267650600228229401496703205376)⟩
def bound141_k001 : RationalInterval := ⟨(6082115158785739566851476478382417/1267650600228229401496703205376),(6082144665383170182492656312653689/1267650600228229401496703205376)⟩
def bound141_k011 : RationalInterval := ⟨(-276726464590423119229410163886661/158456325028528675187087900672),(-2213788455509069305873140025369435/1267650600228229401496703205376)⟩
def bound141_k111 : RationalInterval := ⟨(-1970533589819606660269105994431891/1267650600228229401496703205376),(-985261212949989800522233682385027/633825300114114700748351602688)⟩
def bound142_k000 : RationalInterval := ⟨(-4655950895014352760663313181131367/1267650600228229401496703205376),(-4655933019674228997148872776999477/1267650600228229401496703205376)⟩
def bound142_k001 : RationalInterval := ⟨(5989608451873649850415497451032913/1267650600228229401496703205376),(5989639939627085785459390082062201/1267650600228229401496703205376)⟩
def bound142_k011 : RationalInterval := ⟨(-299512559909973331944388846488133/158456325028528675187087900672),(-2396075677900279840421086542930779/1267650600228229401496703205376)⟩
def bound142_k111 : RationalInterval := ⟨(-1692419181817266187413545355738515/1267650600228229401496703205376),(-846203621372232683921842389702787/633825300114114700748351602688)⟩
def bound143_k000 : RationalInterval := ⟨(-4395410691078913148066652505850471/1267650600228229401496703205376),(-4395391695604407790480114031911477/1267650600228229401496703205376)⟩
def bound143_k001 : RationalInterval := ⟨(5782485931874905236059742247473489/1267650600228229401496703205376),(5782519263458726990338252799088505/1267650600228229401496703205376)⟩
def bound143_k011 : RationalInterval := ⟨(-311993324736681779164534048885317/158456325028528675187087900672),(-2495920326146501930229392820118363/1267650600228229401496703205376)⟩
def bound143_k111 : RationalInterval := ⟨(-1426322292485092556282285054131603/1267650600228229401496703205376),(-713154805426111373330410912405635/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state144.MemAt ξ (coverFlow (9/1) y) ∧
    KAMCoreIIJetStep143.output.Mem KAMCoreIIC0.Family.state144.remainderFrame (SourceJet3.actual (9/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable143.weight_k000 KAMCoreIIJetStep143.context.step.inverse)
      (SourceJet3.actual (9/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound143_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable143.weight_k001 KAMCoreIIJetStep143.context.step.inverse)
      (SourceJet3.actual (9/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound143_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable143.weight_k011 KAMCoreIIJetStep143.context.step.inverse)
      (SourceJet3.actual (9/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound143_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable143.weight_k111 KAMCoreIIJetStep143.context.step.inverse)
      (SourceJet3.actual (9/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound143_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace135.actual_bounds hy
  have ht136 : (KAMCoreIIJetStep136.context.step.position.time : ℝ)+(17/2)=(137/16) := by
    change (((1/16) : ℚ) : ℝ)+(17/2)=(137/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable136.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht136] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace135.bound135_k000.add KAMCoreIICubicObservable136.increment_k000 = bound136_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable136.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht136] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace135.bound135_k001.add KAMCoreIICubicObservable136.increment_k001 = bound136_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable136.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht136] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace135.bound135_k011.add KAMCoreIICubicObservable136.increment_k011 = bound136_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable136.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht136] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace135.bound135_k111.add KAMCoreIICubicObservable136.increment_k111 = bound136_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep136.certificate.sound KAMCoreIIJetStep136.context_accepted KAMCoreIIJetStep136.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep136.certificate.context = KAMCoreIIJetStep136.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht136] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht137 : (KAMCoreIIJetStep137.context.step.position.time : ℝ)+(137/16)=(69/8) := by
    change (((1/16) : ℚ) : ℝ)+(137/16)=(69/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable137.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht137] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound136_k000.add KAMCoreIICubicObservable137.increment_k000 = bound137_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable137.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht137] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound136_k001.add KAMCoreIICubicObservable137.increment_k001 = bound137_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable137.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht137] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound136_k011.add KAMCoreIICubicObservable137.increment_k011 = bound137_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable137.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht137] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound136_k111.add KAMCoreIICubicObservable137.increment_k111 = bound137_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep137.certificate.sound KAMCoreIIJetStep137.context_accepted KAMCoreIIJetStep137.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep137.certificate.context = KAMCoreIIJetStep137.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht137] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht138 : (KAMCoreIIJetStep138.context.step.position.time : ℝ)+(69/8)=(139/16) := by
    change (((1/16) : ℚ) : ℝ)+(69/8)=(139/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable138.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht138] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound137_k000.add KAMCoreIICubicObservable138.increment_k000 = bound138_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable138.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht138] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound137_k001.add KAMCoreIICubicObservable138.increment_k001 = bound138_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable138.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht138] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound137_k011.add KAMCoreIICubicObservable138.increment_k011 = bound138_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable138.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht138] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound137_k111.add KAMCoreIICubicObservable138.increment_k111 = bound138_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep138.certificate.sound KAMCoreIIJetStep138.context_accepted KAMCoreIIJetStep138.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep138.certificate.context = KAMCoreIIJetStep138.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht138] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht139 : (KAMCoreIIJetStep139.context.step.position.time : ℝ)+(139/16)=(35/4) := by
    change (((1/16) : ℚ) : ℝ)+(139/16)=(35/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable139.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht139] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound138_k000.add KAMCoreIICubicObservable139.increment_k000 = bound139_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable139.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht139] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound138_k001.add KAMCoreIICubicObservable139.increment_k001 = bound139_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable139.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht139] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound138_k011.add KAMCoreIICubicObservable139.increment_k011 = bound139_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable139.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht139] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound138_k111.add KAMCoreIICubicObservable139.increment_k111 = bound139_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep139.certificate.sound KAMCoreIIJetStep139.context_accepted KAMCoreIIJetStep139.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep139.certificate.context = KAMCoreIIJetStep139.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht139] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht140 : (KAMCoreIIJetStep140.context.step.position.time : ℝ)+(35/4)=(141/16) := by
    change (((1/16) : ℚ) : ℝ)+(35/4)=(141/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable140.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht140] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound139_k000.add KAMCoreIICubicObservable140.increment_k000 = bound140_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable140.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht140] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound139_k001.add KAMCoreIICubicObservable140.increment_k001 = bound140_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable140.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht140] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound139_k011.add KAMCoreIICubicObservable140.increment_k011 = bound140_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable140.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht140] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound139_k111.add KAMCoreIICubicObservable140.increment_k111 = bound140_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep140.certificate.sound KAMCoreIIJetStep140.context_accepted KAMCoreIIJetStep140.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep140.certificate.context = KAMCoreIIJetStep140.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht140] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht141 : (KAMCoreIIJetStep141.context.step.position.time : ℝ)+(141/16)=(71/8) := by
    change (((1/16) : ℚ) : ℝ)+(141/16)=(71/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable141.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht141] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound140_k000.add KAMCoreIICubicObservable141.increment_k000 = bound141_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable141.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht141] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound140_k001.add KAMCoreIICubicObservable141.increment_k001 = bound141_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable141.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht141] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound140_k011.add KAMCoreIICubicObservable141.increment_k011 = bound141_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable141.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht141] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound140_k111.add KAMCoreIICubicObservable141.increment_k111 = bound141_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep141.certificate.sound KAMCoreIIJetStep141.context_accepted KAMCoreIIJetStep141.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep141.certificate.context = KAMCoreIIJetStep141.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht141] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht142 : (KAMCoreIIJetStep142.context.step.position.time : ℝ)+(71/8)=(143/16) := by
    change (((1/16) : ℚ) : ℝ)+(71/8)=(143/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable142.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht142] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound141_k000.add KAMCoreIICubicObservable142.increment_k000 = bound142_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable142.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht142] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound141_k001.add KAMCoreIICubicObservable142.increment_k001 = bound142_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable142.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht142] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound141_k011.add KAMCoreIICubicObservable142.increment_k011 = bound142_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable142.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht142] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound141_k111.add KAMCoreIICubicObservable142.increment_k111 = bound142_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep142.certificate.sound KAMCoreIIJetStep142.context_accepted KAMCoreIIJetStep142.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep142.certificate.context = KAMCoreIIJetStep142.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht142] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht143 : (KAMCoreIIJetStep143.context.step.position.time : ℝ)+(143/16)=(9/1) := by
    change (((1/16) : ℚ) : ℝ)+(143/16)=(9/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable143.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht143] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound142_k000.add KAMCoreIICubicObservable143.increment_k000 = bound143_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable143.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht143] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound142_k001.add KAMCoreIICubicObservable143.increment_k001 = bound143_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable143.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht143] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound142_k011.add KAMCoreIICubicObservable143.increment_k011 = bound143_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable143.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht143] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound142_k111.add KAMCoreIICubicObservable143.increment_k111 = bound143_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep143.certificate.sound KAMCoreIIJetStep143.context_accepted KAMCoreIIJetStep143.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep143.certificate.context = KAMCoreIIJetStep143.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht143] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace143
