/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace167
import ABCFlow.KAMCoreIICubicObservable168
import ABCFlow.KAMCoreIICubicObservable169
import ABCFlow.KAMCoreIICubicObservable170
import ABCFlow.KAMCoreIICubicObservable171
import ABCFlow.KAMCoreIICubicObservable172
import ABCFlow.KAMCoreIICubicObservable173
import ABCFlow.KAMCoreIICubicObservable174
import ABCFlow.KAMCoreIICubicObservable175
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace175
open FramedCubicObservable
def bound168_k000 : RationalInterval := ⟨(1336112552312632835403879893613977/1267650600228229401496703205376),(1336149613947642738446143162817995/1267650600228229401496703205376)⟩
def bound168_k001 : RationalInterval := ⟨(-2256303511881121320769682731282095/1267650600228229401496703205376),(-2256242267936974394199137225926791/1267650600228229401496703205376)⟩
def bound168_k011 : RationalInterval := ⟨(232420313520480156028507089728955/158456325028528675187087900672),(1859408265277846053187158831815845/1267650600228229401496703205376)⟩
def bound168_k111 : RationalInterval := ⟨(-705594628230924263311214939897235/1267650600228229401496703205376),(-352787183273909651332399924304003/633825300114114700748351602688)⟩
def bound169_k000 : RationalInterval := ⟨(1381635535199641283454758732610969/1267650600228229401496703205376),(1381673263893555977309361363099083/1267650600228229401496703205376)⟩
def bound169_k001 : RationalInterval := ⟨(-2346408196884084749537114143436463/1267650600228229401496703205376),(-2346345836923835654367303026731143/1267650600228229401496703205376)⟩
def bound169_k011 : RationalInterval := ⟨(242498707341104277931127365891515/158456325028528675187087900672),(1940036101156027247401477232155813/1267650600228229401496703205376)⟩
def bound169_k111 : RationalInterval := ⟨(-734459377912747014762924669304211/1267650600228229401496703205376),(-367219462364566130397868196157571/633825300114114700748351602688)⟩
def bound170_k000 : RationalInterval := ⟨(1419507373178969095331734474112409/1267650600228229401496703205376),(1419545804050544303123798908083659/1267650600228229401496703205376)⟩
def bound170_k001 : RationalInterval := ⟨(-2423840543631150897564252407443119/1267650600228229401496703205376),(-2423776997517452854943669053417607/1267650600228229401496703205376)⟩
def bound170_k011 : RationalInterval := ⟨(251389849261551033570197936731579/158456325028528675187087900672),(2011165975446128633254228556536997/1267650600228229401496703205376)⟩
def bound170_k111 : RationalInterval := ⟨(-761276042870627573461581017546131/1267650600228229401496703205376),(-380627700895723805242383608895619/633825300114114700748351602688)⟩
def bound171_k000 : RationalInterval := ⟨(1449708110035965687241933903805849/1267650600228229401496703205376),(1449747283475310247814870121717195/1267650600228229401496703205376)⟩
def bound171_k001 : RationalInterval := ⟨(-2488295533452001686865264530796207/1267650600228229401496703205376),(-2488230721448365328012621477439623/1267650600228229401496703205376)⟩
def bound171_k011 : RationalInterval := ⟨(259040349416549332173840303453627/158456325028528675187087900672),(2072370775675791010379551775677605/1267650600228229401496703205376)⟩
def bound171_k111 : RationalInterval := ⟨(-785779529121300938444156819111315/1267650600228229401496703205376),(-392879351773228936430277926115459/633825300114114700748351602688)⟩
def bound172_k000 : RationalInterval := ⟨(1472035428929902092008235643616665/1267650600228229401496703205376),(1472075391184054862564090991222219/1267650600228229401496703205376)⟩
def bound172_k001 : RationalInterval := ⟨(-2539162547691887233821921361374895/1267650600228229401496703205376),(-2539096379492223911502896757598343/1267650600228229401496703205376)⟩
def bound172_k011 : RationalInterval := ⟨(265368912667373048915876553356731/158456325028528675187087900672),(2123000147787885631186643080731813/1267650600228229401496703205376)⟩
def bound172_k111 : RationalInterval := ⟨(-807665947027867396661713195400595/1267650600228229401496703205376),(-403822470065675912405482786314371/633825300114114700748351602688)⟩
def bound173_k000 : RationalInterval := ⟨(1486097911494209159603629119421849/1267650600228229401496703205376),(1486138715467235411019615724248523/1267650600228229401496703205376)⟩
def bound173_k001 : RationalInterval := ⟨(-2575507630233582742684672438677167/1267650600228229401496703205376),(-2575440003638446576816934303950983/1267650600228229401496703205376)⟩
def bound173_k011 : RationalInterval := ⟨(270263891459486616174120726623675/158456325028528675187087900672),(2162160919234997961656383653829797/1267650600228229401496703205376)⟩
def bound173_k111 : RationalInterval := ⟨(-826582516073314920310676239842707/1267650600228229401496703205376),(-413280665389212516824602529552515/633825300114114700748351602688)⟩
def bound174_k000 : RationalInterval := ⟨(1491305319974682605927846711573913/1267650600228229401496703205376),(1491347025794622019725253876522443/1267650600228229401496703205376)⟩
def bound174_k001 : RationalInterval := ⟨(-2596051232631108874873157784022703/1267650600228229401496703205376),(-2595982032521553955330599746398343/1267650600228229401496703205376)⟩
def bound174_k011 : RationalInterval := ⟨(273580498953468943398059578684859/158456325028528675187087900672),(2188694803880952564441432094432421/1267650600228229401496703205376)⟩
def bound174_k111 : RationalInterval := ⟨(-842117601365894602772120890932627/1267650600228229401496703205376),(-421048120195187685310749554825347/633825300114114700748351602688)⟩
def bound175_k000 : RationalInterval := ⟨(1486855759865048626300115422461337/1267650600228229401496703205376),(1486898435613262661830637877599691/1267650600228229401496703205376)⟩
def bound175_k001 : RationalInterval := ⟨(-2599141191286090301503344254758575/1267650600228229401496703205376),(-2599070288398549780126243996690567/1267650600228229401496703205376)⟩
def bound175_k011 : RationalInterval := ⟨(275137646443170705395033534297531/158456325028528675187087900672),(2201153101423280252476183380253861/1267650600228229401496703205376)⟩
def bound175_k111 : RationalInterval := ⟨(-853790711127668953333007677029779/1267650600228229401496703205376),(-426884576640684226445533457471619/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state176.MemAt ξ (coverFlow (11/1) y) ∧
    KAMCoreIIJetStep175.output.Mem KAMCoreIIC0.Family.state176.remainderFrame (SourceJet3.actual (11/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable175.weight_k000 KAMCoreIIJetStep175.context.step.inverse)
      (SourceJet3.actual (11/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound175_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable175.weight_k001 KAMCoreIIJetStep175.context.step.inverse)
      (SourceJet3.actual (11/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound175_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable175.weight_k011 KAMCoreIIJetStep175.context.step.inverse)
      (SourceJet3.actual (11/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound175_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable175.weight_k111 KAMCoreIIJetStep175.context.step.inverse)
      (SourceJet3.actual (11/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound175_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace167.actual_bounds hy
  have ht168 : (KAMCoreIIJetStep168.context.step.position.time : ℝ)+(21/2)=(169/16) := by
    change (((1/16) : ℚ) : ℝ)+(21/2)=(169/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable168.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht168] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace167.bound167_k000.add KAMCoreIICubicObservable168.increment_k000 = bound168_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable168.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht168] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace167.bound167_k001.add KAMCoreIICubicObservable168.increment_k001 = bound168_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable168.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht168] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace167.bound167_k011.add KAMCoreIICubicObservable168.increment_k011 = bound168_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable168.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht168] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace167.bound167_k111.add KAMCoreIICubicObservable168.increment_k111 = bound168_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep168.certificate.sound KAMCoreIIJetStep168.context_accepted KAMCoreIIJetStep168.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep168.certificate.context = KAMCoreIIJetStep168.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht168] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht169 : (KAMCoreIIJetStep169.context.step.position.time : ℝ)+(169/16)=(85/8) := by
    change (((1/16) : ℚ) : ℝ)+(169/16)=(85/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable169.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht169] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound168_k000.add KAMCoreIICubicObservable169.increment_k000 = bound169_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable169.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht169] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound168_k001.add KAMCoreIICubicObservable169.increment_k001 = bound169_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable169.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht169] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound168_k011.add KAMCoreIICubicObservable169.increment_k011 = bound169_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable169.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht169] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound168_k111.add KAMCoreIICubicObservable169.increment_k111 = bound169_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep169.certificate.sound KAMCoreIIJetStep169.context_accepted KAMCoreIIJetStep169.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep169.certificate.context = KAMCoreIIJetStep169.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht169] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht170 : (KAMCoreIIJetStep170.context.step.position.time : ℝ)+(85/8)=(171/16) := by
    change (((1/16) : ℚ) : ℝ)+(85/8)=(171/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable170.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht170] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound169_k000.add KAMCoreIICubicObservable170.increment_k000 = bound170_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable170.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht170] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound169_k001.add KAMCoreIICubicObservable170.increment_k001 = bound170_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable170.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht170] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound169_k011.add KAMCoreIICubicObservable170.increment_k011 = bound170_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable170.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht170] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound169_k111.add KAMCoreIICubicObservable170.increment_k111 = bound170_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep170.certificate.sound KAMCoreIIJetStep170.context_accepted KAMCoreIIJetStep170.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep170.certificate.context = KAMCoreIIJetStep170.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht170] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht171 : (KAMCoreIIJetStep171.context.step.position.time : ℝ)+(171/16)=(43/4) := by
    change (((1/16) : ℚ) : ℝ)+(171/16)=(43/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable171.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht171] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound170_k000.add KAMCoreIICubicObservable171.increment_k000 = bound171_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable171.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht171] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound170_k001.add KAMCoreIICubicObservable171.increment_k001 = bound171_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable171.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht171] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound170_k011.add KAMCoreIICubicObservable171.increment_k011 = bound171_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable171.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht171] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound170_k111.add KAMCoreIICubicObservable171.increment_k111 = bound171_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep171.certificate.sound KAMCoreIIJetStep171.context_accepted KAMCoreIIJetStep171.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep171.certificate.context = KAMCoreIIJetStep171.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht171] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht172 : (KAMCoreIIJetStep172.context.step.position.time : ℝ)+(43/4)=(173/16) := by
    change (((1/16) : ℚ) : ℝ)+(43/4)=(173/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable172.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht172] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound171_k000.add KAMCoreIICubicObservable172.increment_k000 = bound172_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable172.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht172] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound171_k001.add KAMCoreIICubicObservable172.increment_k001 = bound172_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable172.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht172] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound171_k011.add KAMCoreIICubicObservable172.increment_k011 = bound172_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable172.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht172] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound171_k111.add KAMCoreIICubicObservable172.increment_k111 = bound172_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep172.certificate.sound KAMCoreIIJetStep172.context_accepted KAMCoreIIJetStep172.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep172.certificate.context = KAMCoreIIJetStep172.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht172] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht173 : (KAMCoreIIJetStep173.context.step.position.time : ℝ)+(173/16)=(87/8) := by
    change (((1/16) : ℚ) : ℝ)+(173/16)=(87/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable173.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht173] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound172_k000.add KAMCoreIICubicObservable173.increment_k000 = bound173_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable173.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht173] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound172_k001.add KAMCoreIICubicObservable173.increment_k001 = bound173_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable173.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht173] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound172_k011.add KAMCoreIICubicObservable173.increment_k011 = bound173_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable173.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht173] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound172_k111.add KAMCoreIICubicObservable173.increment_k111 = bound173_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep173.certificate.sound KAMCoreIIJetStep173.context_accepted KAMCoreIIJetStep173.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep173.certificate.context = KAMCoreIIJetStep173.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht173] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht174 : (KAMCoreIIJetStep174.context.step.position.time : ℝ)+(87/8)=(175/16) := by
    change (((1/16) : ℚ) : ℝ)+(87/8)=(175/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable174.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht174] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound173_k000.add KAMCoreIICubicObservable174.increment_k000 = bound174_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable174.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht174] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound173_k001.add KAMCoreIICubicObservable174.increment_k001 = bound174_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable174.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht174] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound173_k011.add KAMCoreIICubicObservable174.increment_k011 = bound174_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable174.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht174] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound173_k111.add KAMCoreIICubicObservable174.increment_k111 = bound174_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep174.certificate.sound KAMCoreIIJetStep174.context_accepted KAMCoreIIJetStep174.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep174.certificate.context = KAMCoreIIJetStep174.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht174] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht175 : (KAMCoreIIJetStep175.context.step.position.time : ℝ)+(175/16)=(11/1) := by
    change (((1/16) : ℚ) : ℝ)+(175/16)=(11/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable175.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht175] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound174_k000.add KAMCoreIICubicObservable175.increment_k000 = bound175_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable175.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht175] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound174_k001.add KAMCoreIICubicObservable175.increment_k001 = bound175_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable175.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht175] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound174_k011.add KAMCoreIICubicObservable175.increment_k011 = bound175_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable175.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht175] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound174_k111.add KAMCoreIICubicObservable175.increment_k111 = bound175_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep175.certificate.sound KAMCoreIIJetStep175.context_accepted KAMCoreIIJetStep175.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep175.certificate.context = KAMCoreIIJetStep175.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht175] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace175
