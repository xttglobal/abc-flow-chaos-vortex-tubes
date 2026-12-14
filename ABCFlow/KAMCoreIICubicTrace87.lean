/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace79
import ABCFlow.KAMCoreIICubicObservable80
import ABCFlow.KAMCoreIICubicObservable81
import ABCFlow.KAMCoreIICubicObservable82
import ABCFlow.KAMCoreIICubicObservable83
import ABCFlow.KAMCoreIICubicObservable84
import ABCFlow.KAMCoreIICubicObservable85
import ABCFlow.KAMCoreIICubicObservable86
import ABCFlow.KAMCoreIICubicObservable87
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace87
open FramedCubicObservable
def bound80_k000 : RationalInterval := ⟨(1628480366042531801215091176291737/1267650600228229401496703205376),(1628480984009038053226714396499403/1267650600228229401496703205376)⟩
def bound80_k001 : RationalInterval := ⟨(-6763717152952934439544690463059631/1267650600228229401496703205376),(-6763714850638538863054827229145223/1267650600228229401496703205376)⟩
def bound80_k011 : RationalInterval := ⟨(1252627787774471041449960737011131/158456325028528675187087900672),(10021025166301125691002744846965925/1267650600228229401496703205376)⟩
def bound80_k111 : RationalInterval := ⟨(-6578935512930620251414291714833811/1267650600228229401496703205376),(-3289467034576265657802712542402691/633825300114114700748351602688)⟩
def bound81_k000 : RationalInterval := ⟨(1521437355421117556608877162315161/1267650600228229401496703205376),(1521438028851263594680767523986891/1267650600228229401496703205376)⟩
def bound81_k001 : RationalInterval := ⟨(-6396391497379015551016428079263407/1267650600228229401496703205376),(-6396388996050214058562744495761543/1267650600228229401496703205376)⟩
def bound81_k011 : RationalInterval := ⟨(1176391597715373611700047542154683/158456325028528675187087900672),(9411135866964850896195803668307109/1267650600228229401496703205376)⟩
def bound81_k111 : RationalInterval := ⟨(-6118521177695133793854808505875859/1267650600228229401496703205376),(-3059259818072447400697355470952579/633825300114114700748351602688)⟩
def bound82_k000 : RationalInterval := ⟨(1396731474605789101504700252601753/1267650600228229401496703205376),(1396732201112558172048309528698315/1267650600228229401496703205376)⟩
def bound82_k001 : RationalInterval := ⟨(-5967865455693822628644957046288047/1267650600228229401496703205376),(-5967862760722320929549729825941639/1267650600228229401496703205376)⟩
def bound82_k011 : RationalInterval := ⟨(1091866005965696734629164764296635/158456325028528675187087900672),(8734931348313935291961886713601189/1267650600228229401496703205376)⟩
def bound82_k111 : RationalInterval := ⟨(-5632507207473606638984026307591571/1267650600228229401496703205376),(-2816252785300884194407807776512131/633825300114114700748351602688)⟩
def bound83_k000 : RationalInterval := ⟨(1260867789313073852849218317368729/1267650600228229401496703205376),(1260868565344433551085825480072651/1267650600228229401496703205376)⟩
def bound83_k001 : RationalInterval := ⟨(-5499853943013078492092015794040495/1267650600228229401496703205376),(-5499851064096750762253537720526983/1267650600228229401496703205376)⟩
def bound83_k011 : RationalInterval := ⟨(1002621482105334024107948444939707/158456325028528675187087900672),(8020975362285355879471130632805541/1267650600228229401496703205376)⟩
def bound83_k111 : RationalInterval := ⟨(-5137381988013349912470908602056083/1267650600228229401496703205376),(-2568690130155338854887698618177667/633825300114114700748351602688)⟩
def bound84_k000 : RationalInterval := ⟨(1119798699681140029825756101787033/1267650600228229401496703205376),(1119799520879583176841121765662155/1267650600228229401496703205376)⟩
def bound84_k001 : RationalInterval := ⟨(-5012206645303784127451704775782063/1267650600228229401496703205376),(-5012203594228949214308781698443399/1267650600228229401496703205376)⟩
def bound84_k011 : RationalInterval := ⟨(911829200306760793281457770132923/158456325028528675187087900672),(7294637301267668994789684696603813/1267650600228229401496703205376)⟩
def bound84_k111 : RationalInterval := ⟨(-4647160807027696580845692768910739/1267650600228229401496703205376),(-2323579496469584303085168525367427/633825300114114700748351602688)⟩
def bound85_k000 : RationalInterval := ⟨(978630990356632053112095600459161/1267650600228229401496703205376),(978631851863939966384235952086475/1267650600228229401496703205376)⟩
def bound85_k001 : RationalInterval := ⟨(-4521991797386354141229726793838255/1267650600228229401496703205376),(-4521988587392413204709394934524039/1267650600228229401496703205376)⟩
def bound85_k011 : RationalInterval := ⟨(822146970842628469818920075457979/158456325028528675187087900672),(6577179646641809808200121505045669/1267650600228229401496703205376)⟩
def bound85_k111 : RationalInterval := ⟨(-4173091588748994366163869494050195/1267650600228229401496703205376),(-2086544846395073221608180055070851/633825300114114700748351602688)⟩
def bound86_k000 : RationalInterval := ⟨(841486900068952813831422690901401/1267650600228229401496703205376),(841487796799708640376014831230411/1267650600228229401496703205376)⟩
def bound86_k001 : RationalInterval := ⟨(-4043069966571398600265940620652207/1267650600228229401496703205376),(-4043066612000108320631531475691655/1267650600228229401496703205376)⟩
def bound86_k011 : RationalInterval := ⟨(735678550212840322583391063700923/158456325028528675187087900672),(5885432449265934999067398091332773/1267650600228229401496703205376)⟩
def bound86_k111 : RationalInterval := ⟨(-3723659262440332799683572471332243/1267650600228229401496703205376),(-1861828644809575786599418238916739/633825300114114700748351602688)⟩
def bound87_k000 : RationalInterval := ⟨(711487858242340065838828561808793/1267650600228229401496703205376),(711488785511112316107812226866635/1267650600228229401496703205376)⟩
def bound87_k001 : RationalInterval := ⟨(-3586052643487015807474122141576879/1267650600228229401496703205376),(-3586049157866132236326881216292999/1267650600228229401496703205376)⟩
def bound87_k011 : RationalInterval := ⟨(653988154166105126591286771119547/158456325028528675187087900672),(5231909435806351716440050560425125/1267650600228229401496703205376)⟩
def bound87_k111 : RationalInterval := ⟨(-3304797097329241266470334025858451/1267650600228229401496703205376),(-1652397526236342552647222593640579/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state88.MemAt ξ (coverFlow (11/2) y) ∧
    KAMCoreIIJetStep87.output.Mem KAMCoreIIC0.Family.state88.remainderFrame (SourceJet3.actual (11/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable87.weight_k000 KAMCoreIIJetStep87.context.step.inverse)
      (SourceJet3.actual (11/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound87_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable87.weight_k001 KAMCoreIIJetStep87.context.step.inverse)
      (SourceJet3.actual (11/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound87_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable87.weight_k011 KAMCoreIIJetStep87.context.step.inverse)
      (SourceJet3.actual (11/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound87_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable87.weight_k111 KAMCoreIIJetStep87.context.step.inverse)
      (SourceJet3.actual (11/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound87_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace79.actual_bounds hy
  have ht80 : (KAMCoreIIJetStep80.context.step.position.time : ℝ)+(5/1)=(81/16) := by
    change (((1/16) : ℚ) : ℝ)+(5/1)=(81/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable80.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht80] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace79.bound79_k000.add KAMCoreIICubicObservable80.increment_k000 = bound80_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable80.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht80] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace79.bound79_k001.add KAMCoreIICubicObservable80.increment_k001 = bound80_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable80.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht80] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace79.bound79_k011.add KAMCoreIICubicObservable80.increment_k011 = bound80_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable80.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht80] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace79.bound79_k111.add KAMCoreIICubicObservable80.increment_k111 = bound80_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep80.certificate.sound KAMCoreIIJetStep80.context_accepted KAMCoreIIJetStep80.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep80.certificate.context = KAMCoreIIJetStep80.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht80] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht81 : (KAMCoreIIJetStep81.context.step.position.time : ℝ)+(81/16)=(41/8) := by
    change (((1/16) : ℚ) : ℝ)+(81/16)=(41/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable81.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht81] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound80_k000.add KAMCoreIICubicObservable81.increment_k000 = bound81_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable81.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht81] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound80_k001.add KAMCoreIICubicObservable81.increment_k001 = bound81_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable81.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht81] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound80_k011.add KAMCoreIICubicObservable81.increment_k011 = bound81_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable81.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht81] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound80_k111.add KAMCoreIICubicObservable81.increment_k111 = bound81_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep81.certificate.sound KAMCoreIIJetStep81.context_accepted KAMCoreIIJetStep81.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep81.certificate.context = KAMCoreIIJetStep81.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht81] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht82 : (KAMCoreIIJetStep82.context.step.position.time : ℝ)+(41/8)=(83/16) := by
    change (((1/16) : ℚ) : ℝ)+(41/8)=(83/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable82.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht82] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound81_k000.add KAMCoreIICubicObservable82.increment_k000 = bound82_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable82.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht82] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound81_k001.add KAMCoreIICubicObservable82.increment_k001 = bound82_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable82.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht82] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound81_k011.add KAMCoreIICubicObservable82.increment_k011 = bound82_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable82.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht82] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound81_k111.add KAMCoreIICubicObservable82.increment_k111 = bound82_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep82.certificate.sound KAMCoreIIJetStep82.context_accepted KAMCoreIIJetStep82.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep82.certificate.context = KAMCoreIIJetStep82.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht82] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht83 : (KAMCoreIIJetStep83.context.step.position.time : ℝ)+(83/16)=(21/4) := by
    change (((1/16) : ℚ) : ℝ)+(83/16)=(21/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable83.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht83] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound82_k000.add KAMCoreIICubicObservable83.increment_k000 = bound83_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable83.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht83] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound82_k001.add KAMCoreIICubicObservable83.increment_k001 = bound83_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable83.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht83] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound82_k011.add KAMCoreIICubicObservable83.increment_k011 = bound83_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable83.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht83] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound82_k111.add KAMCoreIICubicObservable83.increment_k111 = bound83_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep83.certificate.sound KAMCoreIIJetStep83.context_accepted KAMCoreIIJetStep83.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep83.certificate.context = KAMCoreIIJetStep83.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht83] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht84 : (KAMCoreIIJetStep84.context.step.position.time : ℝ)+(21/4)=(85/16) := by
    change (((1/16) : ℚ) : ℝ)+(21/4)=(85/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable84.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht84] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound83_k000.add KAMCoreIICubicObservable84.increment_k000 = bound84_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable84.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht84] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound83_k001.add KAMCoreIICubicObservable84.increment_k001 = bound84_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable84.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht84] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound83_k011.add KAMCoreIICubicObservable84.increment_k011 = bound84_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable84.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht84] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound83_k111.add KAMCoreIICubicObservable84.increment_k111 = bound84_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep84.certificate.sound KAMCoreIIJetStep84.context_accepted KAMCoreIIJetStep84.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep84.certificate.context = KAMCoreIIJetStep84.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht84] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht85 : (KAMCoreIIJetStep85.context.step.position.time : ℝ)+(85/16)=(43/8) := by
    change (((1/16) : ℚ) : ℝ)+(85/16)=(43/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable85.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht85] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound84_k000.add KAMCoreIICubicObservable85.increment_k000 = bound85_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable85.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht85] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound84_k001.add KAMCoreIICubicObservable85.increment_k001 = bound85_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable85.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht85] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound84_k011.add KAMCoreIICubicObservable85.increment_k011 = bound85_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable85.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht85] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound84_k111.add KAMCoreIICubicObservable85.increment_k111 = bound85_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep85.certificate.sound KAMCoreIIJetStep85.context_accepted KAMCoreIIJetStep85.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep85.certificate.context = KAMCoreIIJetStep85.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht85] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht86 : (KAMCoreIIJetStep86.context.step.position.time : ℝ)+(43/8)=(87/16) := by
    change (((1/16) : ℚ) : ℝ)+(43/8)=(87/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable86.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht86] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound85_k000.add KAMCoreIICubicObservable86.increment_k000 = bound86_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable86.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht86] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound85_k001.add KAMCoreIICubicObservable86.increment_k001 = bound86_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable86.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht86] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound85_k011.add KAMCoreIICubicObservable86.increment_k011 = bound86_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable86.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht86] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound85_k111.add KAMCoreIICubicObservable86.increment_k111 = bound86_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep86.certificate.sound KAMCoreIIJetStep86.context_accepted KAMCoreIIJetStep86.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep86.certificate.context = KAMCoreIIJetStep86.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht86] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht87 : (KAMCoreIIJetStep87.context.step.position.time : ℝ)+(87/16)=(11/2) := by
    change (((1/16) : ℚ) : ℝ)+(87/16)=(11/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable87.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht87] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound86_k000.add KAMCoreIICubicObservable87.increment_k000 = bound87_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable87.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht87] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound86_k001.add KAMCoreIICubicObservable87.increment_k001 = bound87_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable87.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht87] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound86_k011.add KAMCoreIICubicObservable87.increment_k011 = bound87_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable87.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht87] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound86_k111.add KAMCoreIICubicObservable87.increment_k111 = bound87_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep87.certificate.sound KAMCoreIIJetStep87.context_accepted KAMCoreIIJetStep87.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep87.certificate.context = KAMCoreIIJetStep87.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht87] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace87
