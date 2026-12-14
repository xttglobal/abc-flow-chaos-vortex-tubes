/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace159
import ABCFlow.KAMCoreIICubicObservable160
import ABCFlow.KAMCoreIICubicObservable161
import ABCFlow.KAMCoreIICubicObservable162
import ABCFlow.KAMCoreIICubicObservable163
import ABCFlow.KAMCoreIICubicObservable164
import ABCFlow.KAMCoreIICubicObservable165
import ABCFlow.KAMCoreIICubicObservable166
import ABCFlow.KAMCoreIICubicObservable167
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace167
open FramedCubicObservable
def bound160_k000 : RationalInterval := ⟨(639978589134890396594206333910425/1267650600228229401496703205376),(640010661566910972181196327493067/1267650600228229401496703205376)⟩
def bound160_k001 : RationalInterval := ⟨(-1023435252194826629067799517834927/1267650600228229401496703205376),(-1023381529351341958385337455995015/1267650600228229401496703205376)⟩
def bound160_k011 : RationalInterval := ⟨(107890109955614716198520175130043/158456325028528675187087900672),(863162178651775719525744686161061/1267650600228229401496703205376)⟩
def bound160_k111 : RationalInterval := ⟨(-429400863524100329195700317224339/1267650600228229401496703205376),(-214691133910232365953356617013379/633825300114114700748351602688)⟩
def bound161_k000 : RationalInterval := ⟨(767456410157978102284287201688985/1267650600228229401496703205376),(767489108748301740187377658371531/1267650600228229401496703205376)⟩
def bound161_k001 : RationalInterval := ⟨(-1237214309091802731029147155279535/1267650600228229401496703205376),(-1237159692576019582311412775905415/1267650600228229401496703205376)⟩
def bound161_k011 : RationalInterval := ⟨(128205472197501746658274926327227/158456325028528675187087900672),(1025685638282568997183021511629989/1267650600228229401496703205376)⟩
def bound161_k111 : RationalInterval := ⟨(-465693479193831273223561262562707/1267650600228229401496703205376),(-232837331561227816624770771114115/633825300114114700748351602688)⟩
def bound162_k000 : RationalInterval := ⟨(880979000823070893550236057910681/1267650600228229401496703205376),(881012318758046793693422034230731/1267650600228229401496703205376)⟩
def bound162_k001 : RationalInterval := ⟨(-1430952412975460180046218296929967/1267650600228229401496703205376),(-1430896902924158854756758711560327/1267650600228229401496703205376)⟩
def bound162_k011 : RationalInterval := ⟨(147010813253878792252412094248379/158456325028528675187087900672),(1176128909533897365432125263731877/1267650600228229401496703205376)⟩
def bound162_k111 : RationalInterval := ⟨(-502221928395909864839751865892243/1267650600228229401496703205376),(-251101447884616754220227621083267/633825300114114700748351602688)⟩
def bound163_k000 : RationalInterval := ⟨(981972757325399071335006859869593/1267650600228229401496703205376),(982006693490765493003918172626379/1267650600228229401496703205376)⟩
def bound163_k001 : RationalInterval := ⟨(-1606437721039309783579236496158383/1267650600228229401496703205376),(-1606381312404745138896757530683527/1267650600228229401496703205376)⟩
def bound163_k011 : RationalInterval := ⟨(164395528267802689858092237780411/158456325028528675187087900672),(1315207155767804693169389443243173/1267650600228229401496703205376)⟩
def bound163_k111 : RationalInterval := ⟨(-538517809896701756442009655999891/1267650600228229401496703205376),(-269249281603473338711431874664579/633825300114114700748351602688)⟩
def bound164_k000 : RationalInterval := ⟨(1071682427804056171100773135596953/1267650600228229401496703205376),(1071716982310327558041003708521931/1267650600228229401496703205376)⟩
def bound164_k001 : RationalInterval := ⟨(-1765239161407776363790384944230063/1267650600228229401496703205376),(-1765181845992681113646223026677895/1267650600228229401496703205376)⟩
def bound164_k011 : RationalInterval := ⟨(180442044009023577863532306953659/158456325028528675187087900672),(1443579792259440743662455378435237/1267650600228229401496703205376)⟩
def bound164_k111 : RationalInterval := ⟨(-574212319916825482144623797108115/1267650600228229401496703205376),(-287096431192346445802207761979523/633825300114114700748351602688)⟩
def bound165_k000 : RationalInterval := ⟨(1151167472538700373920216943082905/1267650600228229401496703205376),(1151202646789717761158238714338763/1267650600228229401496703205376)⟩
def bound165_k001 : RationalInterval := ⟨(-1908684561839782113408350681935535/1267650600228229401496703205376),(-1908626328641682224151289264466055/1267650600228229401496703205376)⟩
def bound165_k011 : RationalInterval := ⟨(195221164360345796750125055014331/158456325028528675187087900672),(1561813280824071305068213562268837/1267650600228229401496703205376)⟩
def bound165_k111 : RationalInterval := ⟨(-609007275567214683496125396057491/1267650600228229401496703205376),(-304493805524435380799917187717251/633825300114114700748351602688)⟩
def bound166_k000 : RationalInterval := ⟨(1221302558153539102498694166658457/1267650600228229401496703205376),(1221338355218107445822846570470859/1267650600228229401496703205376)⟩
def bound166_k001 : RationalInterval := ⟨(-2037847577877125269555518188138159/1267650600228229401496703205376),(-2037788389711510994652089118222471/1267650600228229401496703205376)⟩
def bound166_k011 : RationalInterval := ⟨(208788604635585329140805334136251/158456325028528675187087900672),(1670353361201386357808477046332581/1267650600228229401496703205376)⟩
def bound166_k111 : RationalInterval := ⟨(-642651053607370921612148627897747/1267650600228229401496703205376),(-321315593129262921700586606090371/633825300114114700748351602688)⟩
def bound167_k000 : RationalInterval := ⟨(1282779995028452208470424690539929/1267650600228229401496703205376),(1282816419980006047667651665337803/1267650600228229401496703205376)⟩
def bound167_k001 : RationalInterval := ⟨(-2153539551024415075997558441356975/1267650600228229401496703205376),(-2153479361693250180956019190261895/1267650600228229401496703205376)⟩
def bound167_k011 : RationalInterval := ⟨(221182318874374443357085083825595/158456325028528675187087900672),(1769503670489533435240631704247461/1267650600228229401496703205376)⟩
def bound167_k111 : RationalInterval := ⟨(-674918593627950188857423830089107/1267650600228229401496703205376),(-337449263601141741593863595022467/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state168.MemAt ξ (coverFlow (21/2) y) ∧
    KAMCoreIIJetStep167.output.Mem KAMCoreIIC0.Family.state168.remainderFrame (SourceJet3.actual (21/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable167.weight_k000 KAMCoreIIJetStep167.context.step.inverse)
      (SourceJet3.actual (21/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound167_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable167.weight_k001 KAMCoreIIJetStep167.context.step.inverse)
      (SourceJet3.actual (21/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound167_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable167.weight_k011 KAMCoreIIJetStep167.context.step.inverse)
      (SourceJet3.actual (21/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound167_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable167.weight_k111 KAMCoreIIJetStep167.context.step.inverse)
      (SourceJet3.actual (21/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound167_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace159.actual_bounds hy
  have ht160 : (KAMCoreIIJetStep160.context.step.position.time : ℝ)+(10/1)=(161/16) := by
    change (((1/16) : ℚ) : ℝ)+(10/1)=(161/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable160.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht160] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace159.bound159_k000.add KAMCoreIICubicObservable160.increment_k000 = bound160_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable160.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht160] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace159.bound159_k001.add KAMCoreIICubicObservable160.increment_k001 = bound160_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable160.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht160] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace159.bound159_k011.add KAMCoreIICubicObservable160.increment_k011 = bound160_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable160.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht160] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace159.bound159_k111.add KAMCoreIICubicObservable160.increment_k111 = bound160_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep160.certificate.sound KAMCoreIIJetStep160.context_accepted KAMCoreIIJetStep160.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep160.certificate.context = KAMCoreIIJetStep160.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht160] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht161 : (KAMCoreIIJetStep161.context.step.position.time : ℝ)+(161/16)=(81/8) := by
    change (((1/16) : ℚ) : ℝ)+(161/16)=(81/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable161.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht161] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound160_k000.add KAMCoreIICubicObservable161.increment_k000 = bound161_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable161.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht161] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound160_k001.add KAMCoreIICubicObservable161.increment_k001 = bound161_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable161.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht161] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound160_k011.add KAMCoreIICubicObservable161.increment_k011 = bound161_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable161.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht161] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound160_k111.add KAMCoreIICubicObservable161.increment_k111 = bound161_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep161.certificate.sound KAMCoreIIJetStep161.context_accepted KAMCoreIIJetStep161.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep161.certificate.context = KAMCoreIIJetStep161.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht161] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht162 : (KAMCoreIIJetStep162.context.step.position.time : ℝ)+(81/8)=(163/16) := by
    change (((1/16) : ℚ) : ℝ)+(81/8)=(163/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable162.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht162] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound161_k000.add KAMCoreIICubicObservable162.increment_k000 = bound162_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable162.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht162] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound161_k001.add KAMCoreIICubicObservable162.increment_k001 = bound162_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable162.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht162] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound161_k011.add KAMCoreIICubicObservable162.increment_k011 = bound162_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable162.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht162] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound161_k111.add KAMCoreIICubicObservable162.increment_k111 = bound162_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep162.certificate.sound KAMCoreIIJetStep162.context_accepted KAMCoreIIJetStep162.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep162.certificate.context = KAMCoreIIJetStep162.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht162] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht163 : (KAMCoreIIJetStep163.context.step.position.time : ℝ)+(163/16)=(41/4) := by
    change (((1/16) : ℚ) : ℝ)+(163/16)=(41/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable163.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht163] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound162_k000.add KAMCoreIICubicObservable163.increment_k000 = bound163_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable163.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht163] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound162_k001.add KAMCoreIICubicObservable163.increment_k001 = bound163_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable163.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht163] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound162_k011.add KAMCoreIICubicObservable163.increment_k011 = bound163_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable163.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht163] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound162_k111.add KAMCoreIICubicObservable163.increment_k111 = bound163_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep163.certificate.sound KAMCoreIIJetStep163.context_accepted KAMCoreIIJetStep163.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep163.certificate.context = KAMCoreIIJetStep163.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht163] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht164 : (KAMCoreIIJetStep164.context.step.position.time : ℝ)+(41/4)=(165/16) := by
    change (((1/16) : ℚ) : ℝ)+(41/4)=(165/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable164.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht164] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound163_k000.add KAMCoreIICubicObservable164.increment_k000 = bound164_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable164.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht164] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound163_k001.add KAMCoreIICubicObservable164.increment_k001 = bound164_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable164.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht164] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound163_k011.add KAMCoreIICubicObservable164.increment_k011 = bound164_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable164.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht164] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound163_k111.add KAMCoreIICubicObservable164.increment_k111 = bound164_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep164.certificate.sound KAMCoreIIJetStep164.context_accepted KAMCoreIIJetStep164.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep164.certificate.context = KAMCoreIIJetStep164.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht164] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht165 : (KAMCoreIIJetStep165.context.step.position.time : ℝ)+(165/16)=(83/8) := by
    change (((1/16) : ℚ) : ℝ)+(165/16)=(83/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable165.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht165] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound164_k000.add KAMCoreIICubicObservable165.increment_k000 = bound165_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable165.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht165] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound164_k001.add KAMCoreIICubicObservable165.increment_k001 = bound165_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable165.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht165] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound164_k011.add KAMCoreIICubicObservable165.increment_k011 = bound165_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable165.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht165] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound164_k111.add KAMCoreIICubicObservable165.increment_k111 = bound165_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep165.certificate.sound KAMCoreIIJetStep165.context_accepted KAMCoreIIJetStep165.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep165.certificate.context = KAMCoreIIJetStep165.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht165] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht166 : (KAMCoreIIJetStep166.context.step.position.time : ℝ)+(83/8)=(167/16) := by
    change (((1/16) : ℚ) : ℝ)+(83/8)=(167/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable166.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht166] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound165_k000.add KAMCoreIICubicObservable166.increment_k000 = bound166_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable166.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht166] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound165_k001.add KAMCoreIICubicObservable166.increment_k001 = bound166_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable166.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht166] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound165_k011.add KAMCoreIICubicObservable166.increment_k011 = bound166_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable166.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht166] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound165_k111.add KAMCoreIICubicObservable166.increment_k111 = bound166_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep166.certificate.sound KAMCoreIIJetStep166.context_accepted KAMCoreIIJetStep166.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep166.certificate.context = KAMCoreIIJetStep166.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht166] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht167 : (KAMCoreIIJetStep167.context.step.position.time : ℝ)+(167/16)=(21/2) := by
    change (((1/16) : ℚ) : ℝ)+(167/16)=(21/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable167.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht167] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound166_k000.add KAMCoreIICubicObservable167.increment_k000 = bound167_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable167.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht167] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound166_k001.add KAMCoreIICubicObservable167.increment_k001 = bound167_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable167.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht167] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound166_k011.add KAMCoreIICubicObservable167.increment_k011 = bound167_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable167.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht167] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound166_k111.add KAMCoreIICubicObservable167.increment_k111 = bound167_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep167.certificate.sound KAMCoreIIJetStep167.context_accepted KAMCoreIIJetStep167.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep167.certificate.context = KAMCoreIIJetStep167.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht167] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace167
