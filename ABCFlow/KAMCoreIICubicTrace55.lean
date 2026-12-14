/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace47
import ABCFlow.KAMCoreIICubicObservable48
import ABCFlow.KAMCoreIICubicObservable49
import ABCFlow.KAMCoreIICubicObservable50
import ABCFlow.KAMCoreIICubicObservable51
import ABCFlow.KAMCoreIICubicObservable52
import ABCFlow.KAMCoreIICubicObservable53
import ABCFlow.KAMCoreIICubicObservable54
import ABCFlow.KAMCoreIICubicObservable55
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace55
open FramedCubicObservable
def bound48_k000 : RationalInterval := ⟨(-8588658564460020764997619892839/1267650600228229401496703205376),(-8588657515119426750212149731893/1267650600228229401496703205376)⟩
def bound48_k001 : RationalInterval := ⟨(-39900786277153752649859771248303/1267650600228229401496703205376),(-39900778108281144345100247492743/1267650600228229401496703205376)⟩
def bound48_k011 : RationalInterval := ⟨(32200563904028215102723198743995/158456325028528675187087900672),(257604533958465163739210019003557/1267650600228229401496703205376)⟩
def bound48_k111 : RationalInterval := ⟨(-467990557521379816713024737017235/1267650600228229401496703205376),(-233995266196163751433475251820675/633825300114114700748351602688)⟩
def bound49_k000 : RationalInterval := ⟨(-8718531125951205727814798361191/1267650600228229401496703205376),(-8718529859364459678456545665589/1267650600228229401496703205376)⟩
def bound49_k001 : RationalInterval := ⟨(-50984616303436896248334864199343/1267650600228229401496703205376),(-50984606655741849943492502349959/1267650600228229401496703205376)⟩
def bound49_k011 : RationalInterval := ⟨(37528651952956437391382504207803/158456325028528675187087900672),(300229241665526015679608372878501/1267650600228229401496703205376)⟩
def bound49_k111 : RationalInterval := ⟨(-521942964685983907818100709293459/1267650600228229401496703205376),(-260971468385235675027190415939715/633825300114114700748351602688)⟩
def bound50_k000 : RationalInterval := ⟨(-8692140657236172282536553431655/1267650600228229401496703205376),(-8692139112624711240246366167605/1267650600228229401496703205376)⟩
def bound50_k001 : RationalInterval := ⟨(-64716137338359740557005324922543/1267650600228229401496703205376),(-64716125847679316885456832292999/1267650600228229401496703205376)⟩
def bound50_k011 : RationalInterval := ⟨(43879771874834004075518767068603/158456325028528675187087900672),(351038205053205682666993075903653/1267650600228229401496703205376)⟩
def bound50_k111 : RationalInterval := ⟨(-584656392073980187289973393620371/1267650600228229401496703205376),(-292328180444135172656595026106499/633825300114114700748351602688)⟩
def bound51_k000 : RationalInterval := ⟨(-8420201192314613184240475783783/1267650600228229401496703205376),(-8420199291103377845547911995957/1267650600228229401496703205376)⟩
def bound51_k001 : RationalInterval := ⟨(-81767212273057554014817575874223/1267650600228229401496703205376),(-81767198481189618165177579333767/1267650600228229401496703205376)⟩
def bound51_k011 : RationalInterval := ⟨(51458972537961211149421875230139/158456325028528675187087900672),(411671815222264275378466331843749/1267650600228229401496703205376)⟩
def bound51_k111 : RationalInterval := ⟨(-657619188803965882863739009400211/1267650600228229401496703205376),(-328809576887565277930292047566979/633825300114114700748351602688)⟩
def bound52_k000 : RationalInterval := ⟨(-7773775490944216505374299472487/1267650600228229401496703205376),(-7773773131733760540107167621685/1267650600228229401496703205376)⟩
def bound52_k001 : RationalInterval := ⟨(-102990983025395168030759978905263/1267650600228229401496703205376),(-102990966356608767012021124589703/1267650600228229401496703205376)⟩
def bound52_k011 : RationalInterval := ⟨(60512300874167299934352503928251/158456325028528675187087900672),(484098447814143595775560958106789/1267650600228229401496703205376)⟩
def bound52_k111 : RationalInterval := ⟨(-742545685820332825849196465520019/1267650600228229401496703205376),(-371272823135638101071814319200387/633825300114114700748351602688)⟩
def bound53_k000 : RationalInterval := ⟨(-6568849473805364033099278926439/1267650600228229401496703205376),(-6568846522005936836463476728373/1267650600228229401496703205376)⟩
def bound53_k001 : RationalInterval := ⟨(-129472031287642915724363903643311/1267650600228229401496703205376),(-129472010996815257402662452586631/1267650600228229401496703205376)⟩
def bound53_k011 : RationalInterval := ⟨(71334410472960350548598421386683/158456325028528675187087900672),(570675331810338485281185838685349/1267650600228229401496703205376)⟩
def bound53_k111 : RationalInterval := ⟨(-841398595083334398436229000363411/1267650600228229401496703205376),(-420699275095163748855144847300739/633825300114114700748351602688)⟩
def bound54_k000 : RationalInterval := ⟨(-4545854208531788443238169657959/1267650600228229401496703205376),(-4545850489984220450827999765045/1267650600228229401496703205376)⟩
def bound54_k001 : RationalInterval := ⟨(-162589042783297615517553265585839/1267650600228229401496703205376),(-162589017932152356406221977544839/1267650600228229401496703205376)⟩
def bound54_k011 : RationalInterval := ⟨(84277031367980409056459678741947/158456325028528675187087900672),(674216307765485711339608608890021/1267650600228229401496703205376)⟩
def bound54_k111 : RationalInterval := ⟨(-956407653793147693336510925274515/1267650600228229401496703205376),(-478203801292515272474568205588611/633825300114114700748351602688)⟩
def bound55_k000 : RationalInterval := ⟨(-1343107730067528012201284944487/1267650600228229401496703205376),(-1343103021071612606654835450421/1267650600228229401496703205376)⟩
def bound55_k001 : RationalInterval := ⟨(-204091452470841707685912691715759/1267650600228229401496703205376),(-204091421886652457571968173336711/1267650600228229401496703205376)⟩
def bound55_k011 : RationalInterval := ⟨(99757980378389027166849635907003/158456325028528675187087900672),(798063910565199240874527540927653/1267650600228229401496703205376)⟩
def bound55_k111 : RationalInterval := ⟨(-1090080487561165635011770846182803/1267650600228229401496703205376),(-545040214451409497654374235953283/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state56.MemAt ξ (coverFlow (7/2) y) ∧
    KAMCoreIIJetStep55.output.Mem KAMCoreIIC0.Family.state56.remainderFrame (SourceJet3.actual (7/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable55.weight_k000 KAMCoreIIJetStep55.context.step.inverse)
      (SourceJet3.actual (7/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound55_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable55.weight_k001 KAMCoreIIJetStep55.context.step.inverse)
      (SourceJet3.actual (7/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound55_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable55.weight_k011 KAMCoreIIJetStep55.context.step.inverse)
      (SourceJet3.actual (7/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound55_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable55.weight_k111 KAMCoreIIJetStep55.context.step.inverse)
      (SourceJet3.actual (7/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound55_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace47.actual_bounds hy
  have ht48 : (KAMCoreIIJetStep48.context.step.position.time : ℝ)+(3/1)=(49/16) := by
    change (((1/16) : ℚ) : ℝ)+(3/1)=(49/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable48.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht48] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace47.bound47_k000.add KAMCoreIICubicObservable48.increment_k000 = bound48_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable48.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht48] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace47.bound47_k001.add KAMCoreIICubicObservable48.increment_k001 = bound48_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable48.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht48] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace47.bound47_k011.add KAMCoreIICubicObservable48.increment_k011 = bound48_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable48.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht48] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace47.bound47_k111.add KAMCoreIICubicObservable48.increment_k111 = bound48_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep48.certificate.sound KAMCoreIIJetStep48.context_accepted KAMCoreIIJetStep48.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep48.certificate.context = KAMCoreIIJetStep48.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht48] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht49 : (KAMCoreIIJetStep49.context.step.position.time : ℝ)+(49/16)=(25/8) := by
    change (((1/16) : ℚ) : ℝ)+(49/16)=(25/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable49.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht49] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound48_k000.add KAMCoreIICubicObservable49.increment_k000 = bound49_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable49.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht49] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound48_k001.add KAMCoreIICubicObservable49.increment_k001 = bound49_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable49.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht49] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound48_k011.add KAMCoreIICubicObservable49.increment_k011 = bound49_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable49.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht49] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound48_k111.add KAMCoreIICubicObservable49.increment_k111 = bound49_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep49.certificate.sound KAMCoreIIJetStep49.context_accepted KAMCoreIIJetStep49.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep49.certificate.context = KAMCoreIIJetStep49.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht49] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht50 : (KAMCoreIIJetStep50.context.step.position.time : ℝ)+(25/8)=(51/16) := by
    change (((1/16) : ℚ) : ℝ)+(25/8)=(51/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable50.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht50] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound49_k000.add KAMCoreIICubicObservable50.increment_k000 = bound50_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable50.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht50] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound49_k001.add KAMCoreIICubicObservable50.increment_k001 = bound50_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable50.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht50] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound49_k011.add KAMCoreIICubicObservable50.increment_k011 = bound50_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable50.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht50] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound49_k111.add KAMCoreIICubicObservable50.increment_k111 = bound50_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep50.certificate.sound KAMCoreIIJetStep50.context_accepted KAMCoreIIJetStep50.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep50.certificate.context = KAMCoreIIJetStep50.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht50] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht51 : (KAMCoreIIJetStep51.context.step.position.time : ℝ)+(51/16)=(13/4) := by
    change (((1/16) : ℚ) : ℝ)+(51/16)=(13/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable51.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht51] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound50_k000.add KAMCoreIICubicObservable51.increment_k000 = bound51_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable51.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht51] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound50_k001.add KAMCoreIICubicObservable51.increment_k001 = bound51_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable51.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht51] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound50_k011.add KAMCoreIICubicObservable51.increment_k011 = bound51_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable51.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht51] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound50_k111.add KAMCoreIICubicObservable51.increment_k111 = bound51_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep51.certificate.sound KAMCoreIIJetStep51.context_accepted KAMCoreIIJetStep51.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep51.certificate.context = KAMCoreIIJetStep51.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht51] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht52 : (KAMCoreIIJetStep52.context.step.position.time : ℝ)+(13/4)=(53/16) := by
    change (((1/16) : ℚ) : ℝ)+(13/4)=(53/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable52.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht52] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound51_k000.add KAMCoreIICubicObservable52.increment_k000 = bound52_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable52.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht52] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound51_k001.add KAMCoreIICubicObservable52.increment_k001 = bound52_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable52.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht52] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound51_k011.add KAMCoreIICubicObservable52.increment_k011 = bound52_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable52.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht52] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound51_k111.add KAMCoreIICubicObservable52.increment_k111 = bound52_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep52.certificate.sound KAMCoreIIJetStep52.context_accepted KAMCoreIIJetStep52.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep52.certificate.context = KAMCoreIIJetStep52.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht52] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht53 : (KAMCoreIIJetStep53.context.step.position.time : ℝ)+(53/16)=(27/8) := by
    change (((1/16) : ℚ) : ℝ)+(53/16)=(27/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable53.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht53] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound52_k000.add KAMCoreIICubicObservable53.increment_k000 = bound53_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable53.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht53] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound52_k001.add KAMCoreIICubicObservable53.increment_k001 = bound53_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable53.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht53] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound52_k011.add KAMCoreIICubicObservable53.increment_k011 = bound53_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable53.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht53] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound52_k111.add KAMCoreIICubicObservable53.increment_k111 = bound53_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep53.certificate.sound KAMCoreIIJetStep53.context_accepted KAMCoreIIJetStep53.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep53.certificate.context = KAMCoreIIJetStep53.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht53] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht54 : (KAMCoreIIJetStep54.context.step.position.time : ℝ)+(27/8)=(55/16) := by
    change (((1/16) : ℚ) : ℝ)+(27/8)=(55/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable54.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht54] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound53_k000.add KAMCoreIICubicObservable54.increment_k000 = bound54_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable54.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht54] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound53_k001.add KAMCoreIICubicObservable54.increment_k001 = bound54_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable54.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht54] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound53_k011.add KAMCoreIICubicObservable54.increment_k011 = bound54_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable54.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht54] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound53_k111.add KAMCoreIICubicObservable54.increment_k111 = bound54_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep54.certificate.sound KAMCoreIIJetStep54.context_accepted KAMCoreIIJetStep54.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep54.certificate.context = KAMCoreIIJetStep54.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht54] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht55 : (KAMCoreIIJetStep55.context.step.position.time : ℝ)+(55/16)=(7/2) := by
    change (((1/16) : ℚ) : ℝ)+(55/16)=(7/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable55.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht55] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound54_k000.add KAMCoreIICubicObservable55.increment_k000 = bound55_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable55.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht55] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound54_k001.add KAMCoreIICubicObservable55.increment_k001 = bound55_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable55.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht55] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound54_k011.add KAMCoreIICubicObservable55.increment_k011 = bound55_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable55.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht55] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound54_k111.add KAMCoreIICubicObservable55.increment_k111 = bound55_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep55.certificate.sound KAMCoreIIJetStep55.context_accepted KAMCoreIIJetStep55.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep55.certificate.context = KAMCoreIIJetStep55.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht55] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace55
