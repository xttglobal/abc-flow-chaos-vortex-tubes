/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace111
import ABCFlow.KAMCoreIICubicObservable112
import ABCFlow.KAMCoreIICubicObservable113
import ABCFlow.KAMCoreIICubicObservable114
import ABCFlow.KAMCoreIICubicObservable115
import ABCFlow.KAMCoreIICubicObservable116
import ABCFlow.KAMCoreIICubicObservable117
import ABCFlow.KAMCoreIICubicObservable118
import ABCFlow.KAMCoreIICubicObservable119
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace119
open FramedCubicObservable
def bound112_k000 : RationalInterval := ⟨(-11085824883701045749362262884967/1267650600228229401496703205376),(-11084291226975575630197387289141/1267650600228229401496703205376)⟩
def bound112_k001 : RationalInterval := ⟨(-946115089211658884562032985484975/1267650600228229401496703205376),(-946109695759164205242898942650503/1267650600228229401496703205376)⟩
def bound112_k011 : RationalInterval := ⟨(202002152254333069227677627119035/158456325028528675187087900672),(1616023725728186557688769390075045/1267650600228229401496703205376)⟩
def bound112_k111 : RationalInterval := ⟨(-1115841827507318228801418410491283/1267650600228229401496703205376),(-557919293054817239427570968352899/633825300114114700748351602688)⟩
def bound113_k000 : RationalInterval := ⟨(-16361869795113985439992728863335/1267650600228229401496703205376),(-16360287793570934076970408731189/1267650600228229401496703205376)⟩
def bound113_k001 : RationalInterval := ⟨(-989729016910368101608128529673903/1267650600228229401496703205376),(-989723506249467116776816417040519/1267650600228229401496703205376)⟩
def bound113_k011 : RationalInterval := ⟨(214079257860438242597741372569019/158456325028528675187087900672),(1712640682272689347337615906462885/1267650600228229401496703205376)⟩
def bound113_k111 : RationalInterval := ⟨(-1195536116061952594117609290366355/1267650600228229401496703205376),(-597766409774194691615823677937795/633825300114114700748351602688)⟩
def bound114_k000 : RationalInterval := ⟨(-27541596815996990053977555288679/1267650600228229401496703205376),(-27539960417327649231765709382197/1267650600228229401496703205376)⟩
def bound114_k001 : RationalInterval := ⟨(-1029084815054915016883004209213103/1267650600228229401496703205376),(-1029079177510609819135630300801159/1267650600228229401496703205376)⟩
def bound114_k011 : RationalInterval := ⟨(226554790003087555449460378760635/158456325028528675187087900672),(1812445059951541232264076798745765/1267650600228229401496703205376)⟩
def bound114_k111 : RationalInterval := ⟨(-1282359431499156998998666414816659/1267650600228229401496703205376),(-641178037886794144205603562903683/633825300114114700748351602688)⟩
def bound115_k000 : RationalInterval := ⟨(-46015906594129301974387101352551/1267650600228229401496703205376),(-46014206169984121286999639188021/1267650600228229401496703205376)⟩
def bound115_k001 : RationalInterval := ⟨(-1062032028093975855419442594688687/1267650600228229401496703205376),(-1062026253670742524013364423026823/1267650600228229401496703205376)⟩
def bound115_k011 : RationalInterval := ⟨(239258582200332909298030329132475/158456325028528675187087900672),(1914075527294061421824218004216997/1267650600228229401496703205376)⟩
def bound115_k111 : RationalInterval := ⟨(-1376392886348279539518453708651923/1267650600228229401496703205376),(-688194733341741370491223905982595/633825300114114700748351602688)⟩
def bound116_k000 : RationalInterval := ⟨(-73341887065831737668629005943399/1267650600228229401496703205376),(-73340111784758753615219846406709/1267650600228229401496703205376)⟩
def bound116_k001 : RationalInterval := ⟨(-1086172170492068287785603561270959/1267650600228229401496703205376),(-1086166248759498604597466765846663/1267650600228229401496703205376)⟩
def bound116_k011 : RationalInterval := ⟨(252002353647598326422074852832699/158456325028528675187087900672),(2016025838449225914416406024182949/1267650600228229401496703205376)⟩
def bound116_k111 : RationalInterval := ⟨(-1477732364248501578678362279148947/1267650600228229401496703205376),(-738864437738783367788928252041347/633825300114114700748351602688)⟩
def bound117_k000 : RationalInterval := ⟨(-111254554433179514839567003107943/1267650600228229401496703205376),(-111252692061110131530710598410805/1267650600228229401496703205376)⟩
def bound117_k001 : RationalInterval := ⟨(-1098820771646397369922492551769775/1267650600228229401496703205376),(-1098814691624502729405427921315975/1267650600228229401496703205376)⟩
def bound117_k011 : RationalInterval := ⟨(264573491388741723048803291559355/158456325028528675187087900672),(2116595090551797040956621415537829/1267650600228229401496703205376)⟩
def bound117_k111 : RationalInterval := ⟨(-1586457522941965673090967116086675/1267650600228229401496703205376),(-793226979659375803065507225327747/633825300114114700748351602688)⟩
def bound118_k000 : RationalInterval := ⟨(-161672764087487176250631088587367/1267650600228229401496703205376),(-161670800676992691036152779366965/1267650600228229401496703205376)⟩
def bound118_k001 : RationalInterval := ⟨(-1096973869277407446232617741823663/1267650600228229401496703205376),(-1096967619268770778168053397317767/1267650600228229401496703205376)⟩
def bound118_k011 : RationalInterval := ⟨(276728452748124634213853365466555/158456325028528675187087900672),(2213834943187317190406408417336485/1267650600228229401496703205376)⟩
def bound118_k111 : RationalInterval := ⟨(-1702593460602835566015360317422995/1267650600228229401496703205376),(-851294907824252822332653607114883/633825300114114700748351602688)⟩
def bound119_k000 : RationalInterval := ⟨(-226696216052389323445895504937575/1267650600228229401496703205376),(-226694135771912499495514559865397/1267650600228229401496703205376)⟩
def bound119_k001 : RationalInterval := ⟨(-1077282832404715298288734342852271/1267650600228229401496703205376),(-1077276400143727533185715223783559/1267650600228229401496703205376)⟩
def bound119_k011 : RationalInterval := ⟨(288185954878923452529490659046843/158456325028528675187087900672),(2305495134612854724416190516583589/1267650600228229401496703205376)⟩
def bound119_k111 : RationalInterval := ⟨(-1826063625828277889991275524816275/1267650600228229401496703205376),(-913029946105980563771453585283203/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state120.MemAt ξ (coverFlow (15/2) y) ∧
    KAMCoreIIJetStep119.output.Mem KAMCoreIIC0.Family.state120.remainderFrame (SourceJet3.actual (15/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable119.weight_k000 KAMCoreIIJetStep119.context.step.inverse)
      (SourceJet3.actual (15/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound119_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable119.weight_k001 KAMCoreIIJetStep119.context.step.inverse)
      (SourceJet3.actual (15/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound119_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable119.weight_k011 KAMCoreIIJetStep119.context.step.inverse)
      (SourceJet3.actual (15/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound119_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable119.weight_k111 KAMCoreIIJetStep119.context.step.inverse)
      (SourceJet3.actual (15/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound119_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace111.actual_bounds hy
  have ht112 : (KAMCoreIIJetStep112.context.step.position.time : ℝ)+(7/1)=(113/16) := by
    change (((1/16) : ℚ) : ℝ)+(7/1)=(113/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable112.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht112] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace111.bound111_k000.add KAMCoreIICubicObservable112.increment_k000 = bound112_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable112.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht112] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace111.bound111_k001.add KAMCoreIICubicObservable112.increment_k001 = bound112_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable112.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht112] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace111.bound111_k011.add KAMCoreIICubicObservable112.increment_k011 = bound112_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable112.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht112] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace111.bound111_k111.add KAMCoreIICubicObservable112.increment_k111 = bound112_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep112.certificate.sound KAMCoreIIJetStep112.context_accepted KAMCoreIIJetStep112.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep112.certificate.context = KAMCoreIIJetStep112.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht112] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht113 : (KAMCoreIIJetStep113.context.step.position.time : ℝ)+(113/16)=(57/8) := by
    change (((1/16) : ℚ) : ℝ)+(113/16)=(57/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable113.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht113] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound112_k000.add KAMCoreIICubicObservable113.increment_k000 = bound113_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable113.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht113] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound112_k001.add KAMCoreIICubicObservable113.increment_k001 = bound113_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable113.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht113] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound112_k011.add KAMCoreIICubicObservable113.increment_k011 = bound113_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable113.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht113] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound112_k111.add KAMCoreIICubicObservable113.increment_k111 = bound113_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep113.certificate.sound KAMCoreIIJetStep113.context_accepted KAMCoreIIJetStep113.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep113.certificate.context = KAMCoreIIJetStep113.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht113] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht114 : (KAMCoreIIJetStep114.context.step.position.time : ℝ)+(57/8)=(115/16) := by
    change (((1/16) : ℚ) : ℝ)+(57/8)=(115/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable114.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht114] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound113_k000.add KAMCoreIICubicObservable114.increment_k000 = bound114_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable114.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht114] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound113_k001.add KAMCoreIICubicObservable114.increment_k001 = bound114_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable114.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht114] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound113_k011.add KAMCoreIICubicObservable114.increment_k011 = bound114_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable114.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht114] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound113_k111.add KAMCoreIICubicObservable114.increment_k111 = bound114_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep114.certificate.sound KAMCoreIIJetStep114.context_accepted KAMCoreIIJetStep114.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep114.certificate.context = KAMCoreIIJetStep114.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht114] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht115 : (KAMCoreIIJetStep115.context.step.position.time : ℝ)+(115/16)=(29/4) := by
    change (((1/16) : ℚ) : ℝ)+(115/16)=(29/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable115.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht115] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound114_k000.add KAMCoreIICubicObservable115.increment_k000 = bound115_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable115.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht115] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound114_k001.add KAMCoreIICubicObservable115.increment_k001 = bound115_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable115.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht115] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound114_k011.add KAMCoreIICubicObservable115.increment_k011 = bound115_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable115.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht115] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound114_k111.add KAMCoreIICubicObservable115.increment_k111 = bound115_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep115.certificate.sound KAMCoreIIJetStep115.context_accepted KAMCoreIIJetStep115.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep115.certificate.context = KAMCoreIIJetStep115.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht115] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht116 : (KAMCoreIIJetStep116.context.step.position.time : ℝ)+(29/4)=(117/16) := by
    change (((1/16) : ℚ) : ℝ)+(29/4)=(117/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable116.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht116] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound115_k000.add KAMCoreIICubicObservable116.increment_k000 = bound116_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable116.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht116] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound115_k001.add KAMCoreIICubicObservable116.increment_k001 = bound116_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable116.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht116] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound115_k011.add KAMCoreIICubicObservable116.increment_k011 = bound116_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable116.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht116] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound115_k111.add KAMCoreIICubicObservable116.increment_k111 = bound116_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep116.certificate.sound KAMCoreIIJetStep116.context_accepted KAMCoreIIJetStep116.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep116.certificate.context = KAMCoreIIJetStep116.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht116] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht117 : (KAMCoreIIJetStep117.context.step.position.time : ℝ)+(117/16)=(59/8) := by
    change (((1/16) : ℚ) : ℝ)+(117/16)=(59/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable117.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht117] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound116_k000.add KAMCoreIICubicObservable117.increment_k000 = bound117_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable117.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht117] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound116_k001.add KAMCoreIICubicObservable117.increment_k001 = bound117_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable117.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht117] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound116_k011.add KAMCoreIICubicObservable117.increment_k011 = bound117_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable117.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht117] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound116_k111.add KAMCoreIICubicObservable117.increment_k111 = bound117_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep117.certificate.sound KAMCoreIIJetStep117.context_accepted KAMCoreIIJetStep117.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep117.certificate.context = KAMCoreIIJetStep117.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht117] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht118 : (KAMCoreIIJetStep118.context.step.position.time : ℝ)+(59/8)=(119/16) := by
    change (((1/16) : ℚ) : ℝ)+(59/8)=(119/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable118.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht118] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound117_k000.add KAMCoreIICubicObservable118.increment_k000 = bound118_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable118.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht118] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound117_k001.add KAMCoreIICubicObservable118.increment_k001 = bound118_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable118.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht118] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound117_k011.add KAMCoreIICubicObservable118.increment_k011 = bound118_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable118.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht118] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound117_k111.add KAMCoreIICubicObservable118.increment_k111 = bound118_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep118.certificate.sound KAMCoreIIJetStep118.context_accepted KAMCoreIIJetStep118.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep118.certificate.context = KAMCoreIIJetStep118.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht118] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht119 : (KAMCoreIIJetStep119.context.step.position.time : ℝ)+(119/16)=(15/2) := by
    change (((1/16) : ℚ) : ℝ)+(119/16)=(15/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable119.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht119] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound118_k000.add KAMCoreIICubicObservable119.increment_k000 = bound119_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable119.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht119] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound118_k001.add KAMCoreIICubicObservable119.increment_k001 = bound119_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable119.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht119] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound118_k011.add KAMCoreIICubicObservable119.increment_k011 = bound119_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable119.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht119] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound118_k111.add KAMCoreIICubicObservable119.increment_k111 = bound119_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep119.certificate.sound KAMCoreIIJetStep119.context_accepted KAMCoreIIJetStep119.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep119.certificate.context = KAMCoreIIJetStep119.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht119] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace119
