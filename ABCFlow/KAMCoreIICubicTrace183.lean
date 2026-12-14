/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace175
import ABCFlow.KAMCoreIICubicObservable176
import ABCFlow.KAMCoreIICubicObservable177
import ABCFlow.KAMCoreIICubicObservable178
import ABCFlow.KAMCoreIICubicObservable179
import ABCFlow.KAMCoreIICubicObservable180
import ABCFlow.KAMCoreIICubicObservable181
import ABCFlow.KAMCoreIICubicObservable182
import ABCFlow.KAMCoreIICubicObservable183
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace183
open FramedCubicObservable
def bound176_k000 : RationalInterval := ⟨(1471719653881868255553210855112089/1267650600228229401496703205376),(1471763376375374636615503089638859/1267650600228229401496703205376)⟩
def bound176_k001 : RationalInterval := ⟨(-2582720873929895812053679104437935/1267650600228229401496703205376),(-2582648123088775141594989478668423/1267650600228229401496703205376)⟩
def bound176_k011 : RationalInterval := ⟨(274714394294226295509656265225659/158456325028528675187087900672),(2197768305702786698005153480465573/1267650600228229401496703205376)⟩
def bound176_k111 : RationalInterval := ⟨(-861042324921645294259683923492243/1267650600228229401496703205376),(-430510272235055770199064444196995/633825300114114700748351602688)⟩
def bound177_k000 : RationalInterval := ⟨(1444620549602083604176830647156121/1267650600228229401496703205376),(1444665405912314805014666319896011/1267650600228229401496703205376)⟩
def bound177_k001 : RationalInterval := ⟨(-2544292668305774044680445372509871/1267650600228229401496703205376),(-2544217906170090109403308731263111/1267650600228229401496703205376)⟩
def bound177_k011 : RationalInterval := ⟨(272046036323287423535518541608379/158456325028528675187087900672),(2176422779312309081168945908571301/1267650600228229401496703205376)⟩
def bound177_k111 : RationalInterval := ⟨(-863223642759872665489817430031763/1267650600228229401496703205376),(-431600805744747716421812696176771/633825300114114700748351602688)⟩
def bound178_k000 : RationalInterval := ⟨(1404012914704776311932445128310169/1267650600228229401496703205376),(1404059002636252966281901615750603/1267650600228229401496703205376)⟩
def bound178_k001 : RationalInterval := ⟨(-2480877304153300450927326792625839/1267650600228229401496703205376),(-2480800348460913850219176230512775/1267650600228229401496703205376)⟩
def bound178_k011 : RationalInterval := ⟨(266819877019337236019104969323963/158456325028528675187087900672),(2134614970618024918175413644057765/1267650600228229401496703205376)⟩
def bound178_k111 : RationalInterval := ⟨(-859586378421210796404461569736083/1267650600228229401496703205376),(-429782032788411024389022991833219/633825300114114700748351602688)⟩
def bound179_k000 : RationalInterval := ⟨(1348057253838878296980129382579609/1267650600228229401496703205376),(1348104698123495139914760885247435/1267650600228229401496703205376)⟩
def bound179_k001 : RationalInterval := ⟨(-2388969962546098036900189449334447/1267650600228229401496703205376),(-2388890582695478590426785045145735/1267650600228229401496703205376)⟩
def bound179_k011 : RationalInterval := ⟨(258670813176526388817347545331131/158456325028528675187087900672),(2069424085990374922602071780777125/1267650600228229401496703205376)⟩
def bound179_k111 : RationalInterval := ⟨(-849272935330720679170419060538771/1267650600228229401496703205376),(-424625151698693989248003928807555/633825300114114700748351602688)⟩
def bound180_k000 : RationalInterval := ⟨(1274593198398208256205312194428313/1267650600228229401496703205376),(1274642144689625654386422599261643/1267650600228229401496703205376)⟩
def bound180_k001 : RationalInterval := ⟨(-2264494689017858229262404104859311/1267650600228229401496703205376),(-2264412616916777728648569792358535/1267650600228229401496703205376)⟩
def bound180_k011 : RationalInterval := ⟨(247176909508624982597715528185275/158456325028528675187087900672),(1977474669261316616976722844212389/1267650600228229401496703205376)⟩
def bound180_k111 : RationalInterval := ⟨(-831307504801300282640247253007763/1267650600228229401496703205376),(-415642255078569307501195082127491/633825300114114700748351602688)⟩
def bound181_k000 : RationalInterval := ⟨(1181111571338265181710008053317017/1267650600228229401496703205376),(1181162182292791133227128256077259/1267650600228229401496703205376)⟩
def bound181_k001 : RationalInterval := ⟨(-2102759612210348012362176528232111/1267650600228229401496703205376),(-2102674549235048161893262837540999/1267650600228229401496703205376)⟩
def bound181_k011 : RationalInterval := ⟨(231855248076364176641428992751035/158456325028528675187087900672),(1854903399859273438609629507509413/1267650600228229401496703205376)⟩
def bound181_k111 : RationalInterval := ⟨(-804588915938413595270055960935827/1267650600228229401496703205376),(-402282754431079456134693447325827/633825300114114700748351602688)⟩
def bound182_k000 : RationalInterval := ⟨(1064727059713773109066828396281241/1267650600228229401496703205376),(1064779514660188430026902857719243/1267650600228229401496703205376)⟩
def bound182_k001 : RationalInterval := ⟨(-1898416608826883506815209174838959/1267650600228229401496703205376),(-1898328226186544387002437339572359/1267650600228229401496703205376)⟩
def bound182_k011 : RationalInterval := ⟨(212158470806067509776225778988475/158456325028528675187087900672),(1697331434292118946650285953539237/1267650600228229401496703205376)⟩
def bound182_k111 : RationalInterval := ⟨(-767886408175002640083673045433747/1267650600228229401496703205376),(-383931266967852421144054180665475/633825300114114700748351602688)⟩
def bound183_k000 : RationalInterval := ⟨(922153948354034593191019384847769/1267650600228229401496703205376),(922208443304259747479028678925771/1267650600228229401496703205376)⟩
def bound183_k001 : RationalInterval := ⟨(-1645430730562095743264062312394415/1267650600228229401496703205376),(-1645338663059680031906588140103815/1267650600228229401496703205376)⟩
def bound183_k011 : RationalInterval := ⟨(187472608459384171944480856536507/158456325028528675187087900672),(1499847043879326587101931896855717/1267650600228229401496703205376)⟩
def bound183_k111 : RationalInterval := ⟨(-719839944794727075582682998930835/1267650600228229401496703205376),(-359907771768819226843727110920323/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state184.MemAt ξ (coverFlow (23/2) y) ∧
    KAMCoreIIJetStep183.output.Mem KAMCoreIIC0.Family.state184.remainderFrame (SourceJet3.actual (23/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable183.weight_k000 KAMCoreIIJetStep183.context.step.inverse)
      (SourceJet3.actual (23/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound183_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable183.weight_k001 KAMCoreIIJetStep183.context.step.inverse)
      (SourceJet3.actual (23/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound183_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable183.weight_k011 KAMCoreIIJetStep183.context.step.inverse)
      (SourceJet3.actual (23/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound183_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable183.weight_k111 KAMCoreIIJetStep183.context.step.inverse)
      (SourceJet3.actual (23/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound183_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace175.actual_bounds hy
  have ht176 : (KAMCoreIIJetStep176.context.step.position.time : ℝ)+(11/1)=(177/16) := by
    change (((1/16) : ℚ) : ℝ)+(11/1)=(177/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable176.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht176] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace175.bound175_k000.add KAMCoreIICubicObservable176.increment_k000 = bound176_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable176.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht176] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace175.bound175_k001.add KAMCoreIICubicObservable176.increment_k001 = bound176_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable176.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht176] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace175.bound175_k011.add KAMCoreIICubicObservable176.increment_k011 = bound176_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable176.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht176] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace175.bound175_k111.add KAMCoreIICubicObservable176.increment_k111 = bound176_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep176.certificate.sound KAMCoreIIJetStep176.context_accepted KAMCoreIIJetStep176.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep176.certificate.context = KAMCoreIIJetStep176.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht176] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht177 : (KAMCoreIIJetStep177.context.step.position.time : ℝ)+(177/16)=(89/8) := by
    change (((1/16) : ℚ) : ℝ)+(177/16)=(89/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable177.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht177] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound176_k000.add KAMCoreIICubicObservable177.increment_k000 = bound177_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable177.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht177] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound176_k001.add KAMCoreIICubicObservable177.increment_k001 = bound177_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable177.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht177] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound176_k011.add KAMCoreIICubicObservable177.increment_k011 = bound177_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable177.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht177] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound176_k111.add KAMCoreIICubicObservable177.increment_k111 = bound177_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep177.certificate.sound KAMCoreIIJetStep177.context_accepted KAMCoreIIJetStep177.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep177.certificate.context = KAMCoreIIJetStep177.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht177] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht178 : (KAMCoreIIJetStep178.context.step.position.time : ℝ)+(89/8)=(179/16) := by
    change (((1/16) : ℚ) : ℝ)+(89/8)=(179/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable178.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht178] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound177_k000.add KAMCoreIICubicObservable178.increment_k000 = bound178_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable178.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht178] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound177_k001.add KAMCoreIICubicObservable178.increment_k001 = bound178_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable178.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht178] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound177_k011.add KAMCoreIICubicObservable178.increment_k011 = bound178_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable178.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht178] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound177_k111.add KAMCoreIICubicObservable178.increment_k111 = bound178_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep178.certificate.sound KAMCoreIIJetStep178.context_accepted KAMCoreIIJetStep178.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep178.certificate.context = KAMCoreIIJetStep178.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht178] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht179 : (KAMCoreIIJetStep179.context.step.position.time : ℝ)+(179/16)=(45/4) := by
    change (((1/16) : ℚ) : ℝ)+(179/16)=(45/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable179.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht179] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound178_k000.add KAMCoreIICubicObservable179.increment_k000 = bound179_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable179.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht179] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound178_k001.add KAMCoreIICubicObservable179.increment_k001 = bound179_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable179.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht179] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound178_k011.add KAMCoreIICubicObservable179.increment_k011 = bound179_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable179.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht179] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound178_k111.add KAMCoreIICubicObservable179.increment_k111 = bound179_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep179.certificate.sound KAMCoreIIJetStep179.context_accepted KAMCoreIIJetStep179.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep179.certificate.context = KAMCoreIIJetStep179.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht179] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht180 : (KAMCoreIIJetStep180.context.step.position.time : ℝ)+(45/4)=(181/16) := by
    change (((1/16) : ℚ) : ℝ)+(45/4)=(181/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable180.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht180] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound179_k000.add KAMCoreIICubicObservable180.increment_k000 = bound180_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable180.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht180] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound179_k001.add KAMCoreIICubicObservable180.increment_k001 = bound180_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable180.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht180] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound179_k011.add KAMCoreIICubicObservable180.increment_k011 = bound180_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable180.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht180] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound179_k111.add KAMCoreIICubicObservable180.increment_k111 = bound180_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep180.certificate.sound KAMCoreIIJetStep180.context_accepted KAMCoreIIJetStep180.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep180.certificate.context = KAMCoreIIJetStep180.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht180] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht181 : (KAMCoreIIJetStep181.context.step.position.time : ℝ)+(181/16)=(91/8) := by
    change (((1/16) : ℚ) : ℝ)+(181/16)=(91/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable181.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht181] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound180_k000.add KAMCoreIICubicObservable181.increment_k000 = bound181_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable181.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht181] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound180_k001.add KAMCoreIICubicObservable181.increment_k001 = bound181_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable181.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht181] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound180_k011.add KAMCoreIICubicObservable181.increment_k011 = bound181_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable181.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht181] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound180_k111.add KAMCoreIICubicObservable181.increment_k111 = bound181_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep181.certificate.sound KAMCoreIIJetStep181.context_accepted KAMCoreIIJetStep181.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep181.certificate.context = KAMCoreIIJetStep181.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht181] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht182 : (KAMCoreIIJetStep182.context.step.position.time : ℝ)+(91/8)=(183/16) := by
    change (((1/16) : ℚ) : ℝ)+(91/8)=(183/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable182.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht182] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound181_k000.add KAMCoreIICubicObservable182.increment_k000 = bound182_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable182.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht182] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound181_k001.add KAMCoreIICubicObservable182.increment_k001 = bound182_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable182.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht182] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound181_k011.add KAMCoreIICubicObservable182.increment_k011 = bound182_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable182.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht182] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound181_k111.add KAMCoreIICubicObservable182.increment_k111 = bound182_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep182.certificate.sound KAMCoreIIJetStep182.context_accepted KAMCoreIIJetStep182.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep182.certificate.context = KAMCoreIIJetStep182.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht182] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht183 : (KAMCoreIIJetStep183.context.step.position.time : ℝ)+(183/16)=(23/2) := by
    change (((1/16) : ℚ) : ℝ)+(183/16)=(23/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable183.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht183] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound182_k000.add KAMCoreIICubicObservable183.increment_k000 = bound183_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable183.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht183] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound182_k001.add KAMCoreIICubicObservable183.increment_k001 = bound183_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable183.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht183] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound182_k011.add KAMCoreIICubicObservable183.increment_k011 = bound183_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable183.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht183] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound182_k111.add KAMCoreIICubicObservable183.increment_k111 = bound183_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep183.certificate.sound KAMCoreIIJetStep183.context_accepted KAMCoreIIJetStep183.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep183.certificate.context = KAMCoreIIJetStep183.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht183] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace183
