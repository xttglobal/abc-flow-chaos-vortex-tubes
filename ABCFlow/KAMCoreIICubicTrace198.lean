/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace191
import ABCFlow.KAMCoreIICubicObservable192
import ABCFlow.KAMCoreIICubicObservable193
import ABCFlow.KAMCoreIICubicObservable194
import ABCFlow.KAMCoreIICubicObservable195
import ABCFlow.KAMCoreIICubicObservable196
import ABCFlow.KAMCoreIICubicObservable197
import ABCFlow.KAMCoreIICubicObservable198
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace198
open FramedCubicObservable
def bound192_k000 : RationalInterval := ⟨(-2266312388185522215524307509264999/1267650600228229401496703205376),(-2266227890451490441528263430758965/1267650600228229401496703205376)⟩
def bound192_k001 : RationalInterval := ⟨(4095854725423738330693480966410577/1267650600228229401496703205376),(4096001308626357354672457865893753/1267650600228229401496703205376)⟩
def bound192_k011 : RationalInterval := ⟨(-385009860876301916310273877412421/158456325028528675187087900672),(-3079975206487544786847772123833179/1267650600228229401496703205376)⟩
def bound192_k111 : RationalInterval := ⟨(479389559473778953830695429046893/1267650600228229401496703205376),(239711126552159571334239274870653/633825300114114700748351602688)⟩
def bound193_k000 : RationalInterval := ⟨(-2919805451732093140540887993238119/1267650600228229401496703205376),(-2919716159639668702932155504648757/1267650600228229401496703205376)⟩
def bound193_k001 : RationalInterval := ⟨(5260467905132454490088796996129105/1267650600228229401496703205376),(5260623251994636857208193157830521/1267650600228229401496703205376)⟩
def bound193_k011 : RationalInterval := ⟨(-500728694342148841863344343550533/158456325028528675187087900672),(-4005719759026431800794950425092955/1267650600228229401496703205376)⟩
def bound193_k111 : RationalInterval := ⟨(719992851022063903324893420290669/1267650600228229401496703205376),(360013476597580390350484062021501/633825300114114700748351602688)⟩
def bound194_k000 : RationalInterval := ⟨(-3644613913627424298338729801892455/1267650600228229401496703205376),(-3644519410318207564974348553806389/1267650600228229401496703205376)⟩
def bound194_k001 : RationalInterval := ⟨(6544088914318563470190547601346897/1267650600228229401496703205376),(6544253781487459102083663104972665/1267650600228229401496703205376)⟩
def bound194_k011 : RationalInterval := ⟨(-627798762155318636128503179053637/158456325028528675187087900672),(-5022273663684314483842193509294939/1267650600228229401496703205376)⟩
def bound194_k111 : RationalInterval := ⟨(981440528856658292193496782701165/1267650600228229401496703205376),(490738081922004952083531025819517/633825300114114700748351602688)⟩
def bound195_k000 : RationalInterval := ⟨(-4438306601974948592514356659700327/1267650600228229401496703205376),(-4438206489028676293007523199181365/1267650600228229401496703205376)⟩
def bound195_k001 : RationalInterval := ⟨(7939248467794290920254792967278929/1267650600228229401496703205376),(7939423566567714764170928235091833/1267650600228229401496703205376)⟩
def bound195_k011 : RationalInterval := ⟨(-765286764253327221706757175052869/158456325028528675187087900672),(-6122170563382615335655488310190939/1267650600228229401496703205376)⟩
def bound195_k111 : RationalInterval := ⟨(1260624559820165636156964870390381/1267650600228229401496703205376),(630330919781695370840077175039869/633825300114114700748351602688)⟩
def bound196_k000 : RationalInterval := ⟨(-5294608377657209622939415656874599/1267650600228229401496703205376),(-5294502219217077793619792415810101/1267650600228229401496703205376)⟩
def bound196_k001 : RationalInterval := ⟨(9431367572728341272339207358140753/1267650600228229401496703205376),(9431553724281545596003734486914937/1267650600228229401496703205376)⟩
def bound196_k011 : RationalInterval := ⟨(-911543312012586124077095737166405/158456325028528675187087900672),(-7292215227831396182981954118853467/1267650600228229401496703205376)⟩
def bound196_k111 : RationalInterval := ⟨(1552871531394500897196646878773869/1267650600228229401496703205376),(776455307635405980986686178011005/633825300114114700748351602688)⟩
def bound197_k000 : RationalInterval := ⟨(-6202547643231658878658241719779943/1267650600228229401496703205376),(-6202434998275578065639528906744373/1267650600228229401496703205376)⟩
def bound197_k001 : RationalInterval := ⟨(10997489688604350159863428158738769/1267650600228229401496703205376),(10997687732926119446343883944499065/1267650600228229401496703205376)⟩
def bound197_k011 : RationalInterval := ⟨(-1064093685690766280563398844680773/158456325028528675187087900672),(-8512609875437319570994094489445211/1267650600228229401496703205376)⟩
def bound197_k111 : RationalInterval := ⟨(1851815070928663153088421612847725/1267650600228229401496703205376),(925928065919499616882619724801917/633825300114114700748351602688)⟩
def bound198_k000 : RationalInterval := ⟨(-6364525783744368896148224263668327/1267650600228229401496703205376),(-6364412075237122983968288270049845/1267650600228229401496703205376)⟩
def bound198_k001 : RationalInterval := ⟨(11275052455614829867610254695616849/1267650600228229401496703205376),(11275252437477434074420803285948281/1267650600228229401496703205376)⟩
def bound198_k011 : RationalInterval := ⟨(-1091019518351223247996964780182085/158456325028528675187087900672),(-8728015186593174289504174633624411/1267650600228229401496703205376)⟩
def bound198_k111 : RationalInterval := ⟨(1903894236017087809398890331996781/1267650600228229401496703205376),(951967808114927159065876820076413/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state199.MemAt ξ (coverFlow (1238586462633/100000000000) y) ∧
    KAMCoreIIJetStep198.output.Mem KAMCoreIIC0.Family.state199.remainderFrame (SourceJet3.actual (1238586462633/100000000000) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable198.weight_k000 KAMCoreIIJetStep198.context.step.inverse)
      (SourceJet3.actual (1238586462633/100000000000) y ![1,-1,0] ![1,0,1]).k000 ∈ bound198_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable198.weight_k001 KAMCoreIIJetStep198.context.step.inverse)
      (SourceJet3.actual (1238586462633/100000000000) y ![1,-1,0] ![1,0,1]).k001 ∈ bound198_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable198.weight_k011 KAMCoreIIJetStep198.context.step.inverse)
      (SourceJet3.actual (1238586462633/100000000000) y ![1,-1,0] ![1,0,1]).k011 ∈ bound198_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable198.weight_k111 KAMCoreIIJetStep198.context.step.inverse)
      (SourceJet3.actual (1238586462633/100000000000) y ![1,-1,0] ![1,0,1]).k111 ∈ bound198_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace191.actual_bounds hy
  have ht192 : (KAMCoreIIJetStep192.context.step.position.time : ℝ)+(12/1)=(193/16) := by
    change (((1/16) : ℚ) : ℝ)+(12/1)=(193/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable192.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht192] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace191.bound191_k000.add KAMCoreIICubicObservable192.increment_k000 = bound192_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable192.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht192] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace191.bound191_k001.add KAMCoreIICubicObservable192.increment_k001 = bound192_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable192.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht192] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace191.bound191_k011.add KAMCoreIICubicObservable192.increment_k011 = bound192_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable192.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht192] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace191.bound191_k111.add KAMCoreIICubicObservable192.increment_k111 = bound192_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep192.certificate.sound KAMCoreIIJetStep192.context_accepted KAMCoreIIJetStep192.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep192.certificate.context = KAMCoreIIJetStep192.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht192] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht193 : (KAMCoreIIJetStep193.context.step.position.time : ℝ)+(193/16)=(97/8) := by
    change (((1/16) : ℚ) : ℝ)+(193/16)=(97/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable193.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht193] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound192_k000.add KAMCoreIICubicObservable193.increment_k000 = bound193_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable193.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht193] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound192_k001.add KAMCoreIICubicObservable193.increment_k001 = bound193_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable193.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht193] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound192_k011.add KAMCoreIICubicObservable193.increment_k011 = bound193_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable193.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht193] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound192_k111.add KAMCoreIICubicObservable193.increment_k111 = bound193_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep193.certificate.sound KAMCoreIIJetStep193.context_accepted KAMCoreIIJetStep193.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep193.certificate.context = KAMCoreIIJetStep193.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht193] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht194 : (KAMCoreIIJetStep194.context.step.position.time : ℝ)+(97/8)=(195/16) := by
    change (((1/16) : ℚ) : ℝ)+(97/8)=(195/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable194.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht194] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound193_k000.add KAMCoreIICubicObservable194.increment_k000 = bound194_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable194.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht194] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound193_k001.add KAMCoreIICubicObservable194.increment_k001 = bound194_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable194.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht194] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound193_k011.add KAMCoreIICubicObservable194.increment_k011 = bound194_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable194.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht194] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound193_k111.add KAMCoreIICubicObservable194.increment_k111 = bound194_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep194.certificate.sound KAMCoreIIJetStep194.context_accepted KAMCoreIIJetStep194.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep194.certificate.context = KAMCoreIIJetStep194.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht194] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht195 : (KAMCoreIIJetStep195.context.step.position.time : ℝ)+(195/16)=(49/4) := by
    change (((1/16) : ℚ) : ℝ)+(195/16)=(49/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable195.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht195] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound194_k000.add KAMCoreIICubicObservable195.increment_k000 = bound195_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable195.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht195] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound194_k001.add KAMCoreIICubicObservable195.increment_k001 = bound195_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable195.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht195] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound194_k011.add KAMCoreIICubicObservable195.increment_k011 = bound195_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable195.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht195] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound194_k111.add KAMCoreIICubicObservable195.increment_k111 = bound195_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep195.certificate.sound KAMCoreIIJetStep195.context_accepted KAMCoreIIJetStep195.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep195.certificate.context = KAMCoreIIJetStep195.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht195] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht196 : (KAMCoreIIJetStep196.context.step.position.time : ℝ)+(49/4)=(197/16) := by
    change (((1/16) : ℚ) : ℝ)+(49/4)=(197/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable196.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht196] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound195_k000.add KAMCoreIICubicObservable196.increment_k000 = bound196_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable196.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht196] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound195_k001.add KAMCoreIICubicObservable196.increment_k001 = bound196_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable196.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht196] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound195_k011.add KAMCoreIICubicObservable196.increment_k011 = bound196_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable196.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht196] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound195_k111.add KAMCoreIICubicObservable196.increment_k111 = bound196_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep196.certificate.sound KAMCoreIIJetStep196.context_accepted KAMCoreIIJetStep196.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep196.certificate.context = KAMCoreIIJetStep196.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht196] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht197 : (KAMCoreIIJetStep197.context.step.position.time : ℝ)+(197/16)=(99/8) := by
    change (((1/16) : ℚ) : ℝ)+(197/16)=(99/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable197.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht197] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound196_k000.add KAMCoreIICubicObservable197.increment_k000 = bound197_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable197.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht197] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound196_k001.add KAMCoreIICubicObservable197.increment_k001 = bound197_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable197.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht197] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound196_k011.add KAMCoreIICubicObservable197.increment_k011 = bound197_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable197.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht197] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound196_k111.add KAMCoreIICubicObservable197.increment_k111 = bound197_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep197.certificate.sound KAMCoreIIJetStep197.context_accepted KAMCoreIIJetStep197.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep197.certificate.context = KAMCoreIIJetStep197.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht197] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht198 : (KAMCoreIIJetStep198.context.step.position.time : ℝ)+(99/8)=(1238586462633/100000000000) := by
    change (((1086462633/100000000000) : ℚ) : ℝ)+(99/8)=(1238586462633/100000000000)
    norm_num
  have deltak000 := KAMCoreIICubicObservable198.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht198] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound197_k000.add KAMCoreIICubicObservable198.increment_k000 = bound198_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable198.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht198] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound197_k001.add KAMCoreIICubicObservable198.increment_k001 = bound198_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable198.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht198] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound197_k011.add KAMCoreIICubicObservable198.increment_k011 = bound198_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable198.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht198] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound197_k111.add KAMCoreIICubicObservable198.increment_k111 = bound198_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep198.certificate.sound KAMCoreIIJetStep198.context_accepted KAMCoreIIJetStep198.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep198.certificate.context = KAMCoreIIJetStep198.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht198] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace198
