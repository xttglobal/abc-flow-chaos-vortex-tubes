/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace87
import ABCFlow.KAMCoreIICubicObservable88
import ABCFlow.KAMCoreIICubicObservable89
import ABCFlow.KAMCoreIICubicObservable90
import ABCFlow.KAMCoreIICubicObservable91
import ABCFlow.KAMCoreIICubicObservable92
import ABCFlow.KAMCoreIICubicObservable93
import ABCFlow.KAMCoreIICubicObservable94
import ABCFlow.KAMCoreIICubicObservable95
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace95
open FramedCubicObservable
def bound88_k000 : RationalInterval := ⟨(590823831160368097767077416975769/1267650600228229401496703205376),(590824785356623976916475556535755/1267650600228229401496703205376)⟩
def bound88_k001 : RationalInterval := ⟨(-3158526598614039423545147009117871/1267650600228229401496703205376),(-3158522992611286988595197438716039/1267650600228229401496703205376)⟩
def bound88_k011 : RationalInterval := ⟨(578151229932314375365040989205947/158456325028528675187087900672),(4625214186647386033753643055864997/1267650600228229401496703205376)⟩
def bound88_k111 : RationalInterval := ⟨(-2920219564940979824391379879886227/1267650600228229401496703205376),(-1460108726008572570021284473526403/633825300114114700748351602688)⟩
def bound89_k000 : RationalInterval := ⟨(480873385731572811030439687536025/1267650600228229401496703205376),(480874363355178675811408490405323/1267650600228229401496703205376)⟩
def bound89_k001 : RationalInterval := ⟨(-2765434658267698630576085872258735/1267650600228229401496703205376),(-2765430942363222583655521395796103/1267650600228229401496703205376)⟩
def bound89_k011 : RationalInterval := ⟨(508824912999319010331198579471803/158456325028528675187087900672),(4070603785930682395471879675600037/1267650600228229401496703205376)⟩
def bound89_k111 : RationalInterval := ⟨(-2571807554927688987452253867507091/1267650600228229401496703205376),(-1285902688875673733197048112797827/633825300114114700748351602688)⟩
def bound90_k000 : RationalInterval := ⟨(382346053490066248796931174874521/1267650600228229401496703205376),(382347051731495354749155809566155/1267650600228229401496703205376)⟩
def bound90_k001 : RationalInterval := ⟨(-2409525282969875329233276724162223/1267650600228229401496703205376),(-2409521465865875305646871008372871/1267650600228229401496703205376)⟩
def bound90_k011 : RationalInterval := ⟨(446325383482751814414967788729787/158456325028528675187087900672),(3570607675981971260042220289416357/1267650600228229401496703205376)⟩
def bound90_k111 : RationalInterval := ⟨(-2259996150086838253226207661161875/1267650600228229401496703205376),(-1129996956018956512554104807282819/633825300114114700748351602688)⟩
def bound91_k000 : RationalInterval := ⟨(295426493765448838279769220627865/1267650600228229401496703205376),(295427510740355901980277527944651/1267650600228229401496703205376)⟩
def bound91_k001 : RationalInterval := ⟨(-2091808341952865204320008026304175/1267650600228229401496703205376),(-2091804430130180459251916711782535/1267650600228229401496703205376)⟩
def bound91_k011 : RationalInterval := ⟨(390703327635372028860095328351675/158456325028528675187087900672),(3125631348155454721933060037696677/1267650600228229401496703205376)⟩
def bound91_k111 : RationalInterval := ⟨(-1984133255370059737644269770276243/1267650600228229401496703205376),(-992065479852679028162495431104643/633825300114114700748351602688)⟩
def bound92_k000 : RationalInterval := ⟨(219907419138204036545196673645977/1267650600228229401496703205376),(219908453059854720837050586766795/1267650600228229401496703205376)⟩
def bound92_k001 : RationalInterval := ⟨(-1811977450407279127609621835787951/1267650600228229401496703205376),(-1811973450090131647748608563210375/1267650600228229401496703205376)⟩
def bound92_k011 : RationalInterval := ⟨(341812194990080078350090047780283/158456325028528675187087900672),(2734502399011437132820626540616869/1267650600228229401496703205376)⟩
def bound92_k111 : RationalInterval := ⟨(-1742792033470985487625867406245267/1267650600228229401496703205376),(-871394841648136333244166685644931/633825300114114700748351602688)⟩
def bound93_k000 : RationalInterval := ⟨(155304318467156028191293152345497/1267650600228229401496703205376),(155305367642977401041805010673099/1267650600228229401496703205376)⟩
def bound93_k001 : RationalInterval := ⟨(-1568777618446390560755578338913967/1267650600228229401496703205376),(-1568773535585591609658911415986311/1267650600228229401496703205376)⟩
def bound93_k011 : RationalInterval := ⟨(299366635904044117051716800279995/158456325028528675187087900672),(2394938031728835439182475775990949/1267650600228229401496703205376)⟩
def bound93_k111 : RationalInterval := ⟨(-1534030743275024721776429075692947/1267650600228229401496703205376),(-767014170767537787032439678621827/633825300114114700748351602688)⟩
def bound94_k000 : RationalInterval := ⟨(100949419577169110162056279670169/1267650600228229401496703205376),(100950483285977641559018914848203/1267650600228229401496703205376)⟩
def bound94_k001 : RationalInterval := ⟨(-1360310182288351868504086867193519/1267650600228229401496703205376),(-1360306022412831061077278728775815/1267650600228229401496703205376)⟩
def bound94_k011 : RationalInterval := ⟨(262990383758665633119989693871547/158456325028528675187087900672),(2103928113866422556525334313852069/1267650600228229401496703205376)⟩
def bound94_k111 : RationalInterval := ⟨(-1355600556380489194963331613359507/1267650600228229401496703205376),(-677799052884503408931886294423683/633825300114114700748351602688)⟩
def bound95_k000 : RationalInterval := ⟨(56065197421967818860202824482201/1267650600228229401496703205376),(56066276722800309447318449561035/1267650600228229401496703205376)⟩
def bound95_k001 : RationalInterval := ⟨(-1184275587535807715042517589012143/1267650600228229401496703205376),(-1184271353975565526864093458589831/1267650600228229401496703205376)⟩
def bound95_k011 : RationalInterval := ⟨(232254025660259916120574621578683/158456325028528675187087900672),(1858037345221286101715423175138469/1267650600228229401496703205376)⟩
def bound95_k111 : RationalInterval := ⟨(-1205105977085945534467498503470483/1267650600228229401496703205376),(-602551739392739028245329647818883/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state96.MemAt ξ (coverFlow (6/1) y) ∧
    KAMCoreIIJetStep95.output.Mem KAMCoreIIC0.Family.state96.remainderFrame (SourceJet3.actual (6/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable95.weight_k000 KAMCoreIIJetStep95.context.step.inverse)
      (SourceJet3.actual (6/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound95_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable95.weight_k001 KAMCoreIIJetStep95.context.step.inverse)
      (SourceJet3.actual (6/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound95_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable95.weight_k011 KAMCoreIIJetStep95.context.step.inverse)
      (SourceJet3.actual (6/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound95_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable95.weight_k111 KAMCoreIIJetStep95.context.step.inverse)
      (SourceJet3.actual (6/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound95_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace87.actual_bounds hy
  have ht88 : (KAMCoreIIJetStep88.context.step.position.time : ℝ)+(11/2)=(89/16) := by
    change (((1/16) : ℚ) : ℝ)+(11/2)=(89/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable88.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht88] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace87.bound87_k000.add KAMCoreIICubicObservable88.increment_k000 = bound88_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable88.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht88] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace87.bound87_k001.add KAMCoreIICubicObservable88.increment_k001 = bound88_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable88.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht88] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace87.bound87_k011.add KAMCoreIICubicObservable88.increment_k011 = bound88_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable88.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht88] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace87.bound87_k111.add KAMCoreIICubicObservable88.increment_k111 = bound88_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep88.certificate.sound KAMCoreIIJetStep88.context_accepted KAMCoreIIJetStep88.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep88.certificate.context = KAMCoreIIJetStep88.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht88] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht89 : (KAMCoreIIJetStep89.context.step.position.time : ℝ)+(89/16)=(45/8) := by
    change (((1/16) : ℚ) : ℝ)+(89/16)=(45/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable89.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht89] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound88_k000.add KAMCoreIICubicObservable89.increment_k000 = bound89_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable89.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht89] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound88_k001.add KAMCoreIICubicObservable89.increment_k001 = bound89_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable89.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht89] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound88_k011.add KAMCoreIICubicObservable89.increment_k011 = bound89_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable89.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht89] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound88_k111.add KAMCoreIICubicObservable89.increment_k111 = bound89_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep89.certificate.sound KAMCoreIIJetStep89.context_accepted KAMCoreIIJetStep89.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep89.certificate.context = KAMCoreIIJetStep89.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht89] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht90 : (KAMCoreIIJetStep90.context.step.position.time : ℝ)+(45/8)=(91/16) := by
    change (((1/16) : ℚ) : ℝ)+(45/8)=(91/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable90.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht90] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound89_k000.add KAMCoreIICubicObservable90.increment_k000 = bound90_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable90.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht90] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound89_k001.add KAMCoreIICubicObservable90.increment_k001 = bound90_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable90.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht90] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound89_k011.add KAMCoreIICubicObservable90.increment_k011 = bound90_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable90.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht90] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound89_k111.add KAMCoreIICubicObservable90.increment_k111 = bound90_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep90.certificate.sound KAMCoreIIJetStep90.context_accepted KAMCoreIIJetStep90.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep90.certificate.context = KAMCoreIIJetStep90.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht90] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht91 : (KAMCoreIIJetStep91.context.step.position.time : ℝ)+(91/16)=(23/4) := by
    change (((1/16) : ℚ) : ℝ)+(91/16)=(23/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable91.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht91] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound90_k000.add KAMCoreIICubicObservable91.increment_k000 = bound91_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable91.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht91] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound90_k001.add KAMCoreIICubicObservable91.increment_k001 = bound91_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable91.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht91] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound90_k011.add KAMCoreIICubicObservable91.increment_k011 = bound91_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable91.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht91] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound90_k111.add KAMCoreIICubicObservable91.increment_k111 = bound91_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep91.certificate.sound KAMCoreIIJetStep91.context_accepted KAMCoreIIJetStep91.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep91.certificate.context = KAMCoreIIJetStep91.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht91] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht92 : (KAMCoreIIJetStep92.context.step.position.time : ℝ)+(23/4)=(93/16) := by
    change (((1/16) : ℚ) : ℝ)+(23/4)=(93/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable92.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht92] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound91_k000.add KAMCoreIICubicObservable92.increment_k000 = bound92_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable92.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht92] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound91_k001.add KAMCoreIICubicObservable92.increment_k001 = bound92_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable92.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht92] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound91_k011.add KAMCoreIICubicObservable92.increment_k011 = bound92_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable92.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht92] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound91_k111.add KAMCoreIICubicObservable92.increment_k111 = bound92_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep92.certificate.sound KAMCoreIIJetStep92.context_accepted KAMCoreIIJetStep92.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep92.certificate.context = KAMCoreIIJetStep92.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht92] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht93 : (KAMCoreIIJetStep93.context.step.position.time : ℝ)+(93/16)=(47/8) := by
    change (((1/16) : ℚ) : ℝ)+(93/16)=(47/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable93.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht93] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound92_k000.add KAMCoreIICubicObservable93.increment_k000 = bound93_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable93.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht93] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound92_k001.add KAMCoreIICubicObservable93.increment_k001 = bound93_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable93.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht93] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound92_k011.add KAMCoreIICubicObservable93.increment_k011 = bound93_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable93.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht93] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound92_k111.add KAMCoreIICubicObservable93.increment_k111 = bound93_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep93.certificate.sound KAMCoreIIJetStep93.context_accepted KAMCoreIIJetStep93.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep93.certificate.context = KAMCoreIIJetStep93.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht93] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht94 : (KAMCoreIIJetStep94.context.step.position.time : ℝ)+(47/8)=(95/16) := by
    change (((1/16) : ℚ) : ℝ)+(47/8)=(95/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable94.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht94] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound93_k000.add KAMCoreIICubicObservable94.increment_k000 = bound94_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable94.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht94] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound93_k001.add KAMCoreIICubicObservable94.increment_k001 = bound94_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable94.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht94] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound93_k011.add KAMCoreIICubicObservable94.increment_k011 = bound94_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable94.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht94] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound93_k111.add KAMCoreIICubicObservable94.increment_k111 = bound94_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep94.certificate.sound KAMCoreIIJetStep94.context_accepted KAMCoreIIJetStep94.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep94.certificate.context = KAMCoreIIJetStep94.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht94] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht95 : (KAMCoreIIJetStep95.context.step.position.time : ℝ)+(95/16)=(6/1) := by
    change (((1/16) : ℚ) : ℝ)+(95/16)=(6/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable95.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht95] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound94_k000.add KAMCoreIICubicObservable95.increment_k000 = bound95_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable95.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht95] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound94_k001.add KAMCoreIICubicObservable95.increment_k001 = bound95_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable95.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht95] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound94_k011.add KAMCoreIICubicObservable95.increment_k011 = bound95_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable95.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht95] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound94_k111.add KAMCoreIICubicObservable95.increment_k111 = bound95_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep95.certificate.sound KAMCoreIIJetStep95.context_accepted KAMCoreIIJetStep95.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep95.certificate.context = KAMCoreIIJetStep95.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht95] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace95
