/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace23
import ABCFlow.KAMCoreIICubicObservable24
import ABCFlow.KAMCoreIICubicObservable25
import ABCFlow.KAMCoreIICubicObservable26
import ABCFlow.KAMCoreIICubicObservable27
import ABCFlow.KAMCoreIICubicObservable28
import ABCFlow.KAMCoreIICubicObservable29
import ABCFlow.KAMCoreIICubicObservable30
import ABCFlow.KAMCoreIICubicObservable31
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace31
open FramedCubicObservable
def bound24_k000 : RationalInterval := ⟨(-2583267133904847672690714428007/1267650600228229401496703205376),(-2583267020206171506545839170101/1267650600228229401496703205376)⟩
def bound24_k001 : RationalInterval := ⟨(5086449105493126744132046442833/1267650600228229401496703205376),(5086450161483381824216348891001/1267650600228229401496703205376)⟩
def bound24_k011 : RationalInterval := ⟨(3012587284798036433003759728059/158456325028528675187087900672),(24100702084962788697220329790629/1267650600228229401496703205376)⟩
def bound24_k111 : RationalInterval := ⟨(-105012694769239076501256349318547/1267650600228229401496703205376),(-52506344633818298155550556608643/633825300114114700748351602688)⟩
def bound25_k000 : RationalInterval := ⟨(-2813946877285083182635066671719/1267650600228229401496703205376),(-2813946757984361425605521957429/1267650600228229401496703205376)⟩
def bound25_k001 : RationalInterval := ⟨(5512413387943339777040099463505/1267650600228229401496703205376),(5512414499701560956462196987769/1267650600228229401496703205376)⟩
def bound25_k011 : RationalInterval := ⟨(3131240441745917566922777097659/158456325028528675187087900672),(25049927557982221851405381033125/1267650600228229401496703205376)⟩
def bound25_k111 : RationalInterval := ⟨(-108325822190705321217879605935507/1267650600228229401496703205376),(-54162908169334445468979705469059/633825300114114700748351602688)⟩
def bound26_k000 : RationalInterval := ⟨(-3041974274784423081982630904423/1267650600228229401496703205376),(-3041974149565755241806140662325/1267650600228229401496703205376)⟩
def bound26_k001 : RationalInterval := ⟨(5860902397787167170256163721553/1267650600228229401496703205376),(5860903568222175405139131242361/1267650600228229401496703205376)⟩
def bound26_k011 : RationalInterval := ⟨(3276006778077615168259021796795/158456325028528675187087900672),(26208058474338633932959343729829/1267650600228229401496703205376)⟩
def bound26_k111 : RationalInterval := ⟨(-111971978185497752880196382260627/1267650600228229401496703205376),(-55985985989026258109066341832835/633825300114114700748351602688)⟩
def bound27_k000 : RationalInterval := ⟨(-3267029556450087060060811641447/1267650600228229401496703205376),(-3267029424937620726235543757365/1267650600228229401496703205376)⟩
def bound27_k001 : RationalInterval := ⟨(6128280353515138924345419780433/1267650600228229401496703205376),(6128281586011911752214960019321/1267650600228229401496703205376)⟩
def bound27_k011 : RationalInterval := ⟨(3449848254064697439658374264251/158456325028528675187087900672),(27598790517446267023510835584165/1267650600228229401496703205376)⟩
def bound27_k111 : RationalInterval := ⟨(-115996214474882778607676543630739/1267650600228229401496703205376),(-57998103952966043323554167314563/633825300114114700748351602688)⟩
def bound28_k000 : RationalInterval := ⟨(-3489157501370544107276683526759/1267650600228229401496703205376),(-3489157363028170780160454156853/1267650600228229401496703205376)⟩
def bound28_k001 : RationalInterval := ⟨(6311435540714696890646145421649/1267650600228229401496703205376),(6311436839977154050298194040697/1267650600228229401496703205376)⟩
def bound28_k011 : RationalInterval := ⟨(3655842944057166081038909896123/158456325028528675187087900672),(29246748286002009407975602543781/1267650600228229401496703205376)⟩
def bound28_k111 : RationalInterval := ⟨(-120441082529927817616044764069267/1267650600228229401496703205376),(-60220537794470442666946552191107/633825300114114700748351602688)⟩
def bound29_k000 : RationalInterval := ⟨(-3708719541255621607468293243495/1267650600228229401496703205376),(-3708719395390435462792387355189/1267650600228229401496703205376)⟩
def bound29_k001 : RationalInterval := ⟨(6407211417965937434115162919249/1267650600228229401496703205376),(6407212789912025008696665446265/1267650600228229401496703205376)⟩
def bound29_k011 : RationalInterval := ⟨(3897375700358898315400701474235/158456325028528675187087900672),(31179010601938301479845221129381/1267650600228229401496703205376)⟩
def bound29_k111 : RationalInterval := ⟨(-125349001523534513293144508759443/1267650600228229401496703205376),(-62674497097938654015717344860291/633825300114114700748351602688)⟩
def bound30_k000 : RationalInterval := ⟨(-3926350730416427948929960985191/1267650600228229401496703205376),(-3926350576219078090460372001333/1267650600228229401496703205376)⟩
def bound30_k001 : RationalInterval := ⟨(6411841250659864370555930169681/1267650600228229401496703205376),(6411842702109113059816386467705/1267650600228229401496703205376)⟩
def bound30_k011 : RationalInterval := ⟨(4178338571693652964993407841723/158456325028528675187087900672),(33426713857385644471468861447333/1267650600228229401496703205376)⟩
def bound30_k111 : RationalInterval := ⟨(-130764704049103842636427479121299/1267650600228229401496703205376),(-65382348158962055381160609241219/633825300114114700748351602688)⟩
def bound31_k000 : RationalInterval := ⟨(-4142922432236772096410310230631/1267650600228229401496703205376),(-4142922268728428166735825068597/1267650600228229401496703205376)⟩
def bound31_k001 : RationalInterval := ⟨(6320376329422975928698659819857/1267650600228229401496703205376),(6320377868476965145510383589241/1267650600228229401496703205376)⟩
def bound31_k011 : RationalInterval := ⟨(4503344529454172620573316412859/158456325028528675187087900672),(36026761826356753655367871782053/1267650600228229401496703205376)⟩
def bound31_k111 : RationalInterval := ⟨(-136737775754623629403950838349203/1267650600228229401496703205376),(-68368883800710796227263334766723/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state32.MemAt ξ (coverFlow (2/1) y) ∧
    KAMCoreIIJetStep31.output.Mem KAMCoreIIC0.Family.state32.remainderFrame (SourceJet3.actual (2/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable31.weight_k000 KAMCoreIIJetStep31.context.step.inverse)
      (SourceJet3.actual (2/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound31_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable31.weight_k001 KAMCoreIIJetStep31.context.step.inverse)
      (SourceJet3.actual (2/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound31_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable31.weight_k011 KAMCoreIIJetStep31.context.step.inverse)
      (SourceJet3.actual (2/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound31_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable31.weight_k111 KAMCoreIIJetStep31.context.step.inverse)
      (SourceJet3.actual (2/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound31_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace23.actual_bounds hy
  have ht24 : (KAMCoreIIJetStep24.context.step.position.time : ℝ)+(3/2)=(25/16) := by
    change (((1/16) : ℚ) : ℝ)+(3/2)=(25/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable24.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht24] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace23.bound23_k000.add KAMCoreIICubicObservable24.increment_k000 = bound24_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable24.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht24] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace23.bound23_k001.add KAMCoreIICubicObservable24.increment_k001 = bound24_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable24.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht24] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace23.bound23_k011.add KAMCoreIICubicObservable24.increment_k011 = bound24_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable24.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht24] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace23.bound23_k111.add KAMCoreIICubicObservable24.increment_k111 = bound24_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep24.certificate.sound KAMCoreIIJetStep24.context_accepted KAMCoreIIJetStep24.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep24.certificate.context = KAMCoreIIJetStep24.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht24] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht25 : (KAMCoreIIJetStep25.context.step.position.time : ℝ)+(25/16)=(13/8) := by
    change (((1/16) : ℚ) : ℝ)+(25/16)=(13/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable25.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht25] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound24_k000.add KAMCoreIICubicObservable25.increment_k000 = bound25_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable25.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht25] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound24_k001.add KAMCoreIICubicObservable25.increment_k001 = bound25_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable25.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht25] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound24_k011.add KAMCoreIICubicObservable25.increment_k011 = bound25_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable25.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht25] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound24_k111.add KAMCoreIICubicObservable25.increment_k111 = bound25_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep25.certificate.sound KAMCoreIIJetStep25.context_accepted KAMCoreIIJetStep25.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep25.certificate.context = KAMCoreIIJetStep25.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht25] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht26 : (KAMCoreIIJetStep26.context.step.position.time : ℝ)+(13/8)=(27/16) := by
    change (((1/16) : ℚ) : ℝ)+(13/8)=(27/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable26.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht26] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound25_k000.add KAMCoreIICubicObservable26.increment_k000 = bound26_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable26.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht26] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound25_k001.add KAMCoreIICubicObservable26.increment_k001 = bound26_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable26.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht26] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound25_k011.add KAMCoreIICubicObservable26.increment_k011 = bound26_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable26.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht26] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound25_k111.add KAMCoreIICubicObservable26.increment_k111 = bound26_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep26.certificate.sound KAMCoreIIJetStep26.context_accepted KAMCoreIIJetStep26.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep26.certificate.context = KAMCoreIIJetStep26.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht26] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht27 : (KAMCoreIIJetStep27.context.step.position.time : ℝ)+(27/16)=(7/4) := by
    change (((1/16) : ℚ) : ℝ)+(27/16)=(7/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable27.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht27] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound26_k000.add KAMCoreIICubicObservable27.increment_k000 = bound27_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable27.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht27] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound26_k001.add KAMCoreIICubicObservable27.increment_k001 = bound27_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable27.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht27] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound26_k011.add KAMCoreIICubicObservable27.increment_k011 = bound27_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable27.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht27] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound26_k111.add KAMCoreIICubicObservable27.increment_k111 = bound27_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep27.certificate.sound KAMCoreIIJetStep27.context_accepted KAMCoreIIJetStep27.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep27.certificate.context = KAMCoreIIJetStep27.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht27] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht28 : (KAMCoreIIJetStep28.context.step.position.time : ℝ)+(7/4)=(29/16) := by
    change (((1/16) : ℚ) : ℝ)+(7/4)=(29/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable28.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht28] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound27_k000.add KAMCoreIICubicObservable28.increment_k000 = bound28_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable28.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht28] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound27_k001.add KAMCoreIICubicObservable28.increment_k001 = bound28_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable28.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht28] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound27_k011.add KAMCoreIICubicObservable28.increment_k011 = bound28_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable28.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht28] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound27_k111.add KAMCoreIICubicObservable28.increment_k111 = bound28_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep28.certificate.sound KAMCoreIIJetStep28.context_accepted KAMCoreIIJetStep28.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep28.certificate.context = KAMCoreIIJetStep28.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht28] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht29 : (KAMCoreIIJetStep29.context.step.position.time : ℝ)+(29/16)=(15/8) := by
    change (((1/16) : ℚ) : ℝ)+(29/16)=(15/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable29.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht29] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound28_k000.add KAMCoreIICubicObservable29.increment_k000 = bound29_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable29.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht29] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound28_k001.add KAMCoreIICubicObservable29.increment_k001 = bound29_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable29.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht29] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound28_k011.add KAMCoreIICubicObservable29.increment_k011 = bound29_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable29.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht29] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound28_k111.add KAMCoreIICubicObservable29.increment_k111 = bound29_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep29.certificate.sound KAMCoreIIJetStep29.context_accepted KAMCoreIIJetStep29.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep29.certificate.context = KAMCoreIIJetStep29.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht29] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht30 : (KAMCoreIIJetStep30.context.step.position.time : ℝ)+(15/8)=(31/16) := by
    change (((1/16) : ℚ) : ℝ)+(15/8)=(31/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable30.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht30] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound29_k000.add KAMCoreIICubicObservable30.increment_k000 = bound30_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable30.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht30] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound29_k001.add KAMCoreIICubicObservable30.increment_k001 = bound30_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable30.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht30] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound29_k011.add KAMCoreIICubicObservable30.increment_k011 = bound30_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable30.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht30] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound29_k111.add KAMCoreIICubicObservable30.increment_k111 = bound30_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep30.certificate.sound KAMCoreIIJetStep30.context_accepted KAMCoreIIJetStep30.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep30.certificate.context = KAMCoreIIJetStep30.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht30] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht31 : (KAMCoreIIJetStep31.context.step.position.time : ℝ)+(31/16)=(2/1) := by
    change (((1/16) : ℚ) : ℝ)+(31/16)=(2/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable31.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht31] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound30_k000.add KAMCoreIICubicObservable31.increment_k000 = bound31_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable31.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht31] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound30_k001.add KAMCoreIICubicObservable31.increment_k001 = bound31_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable31.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht31] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound30_k011.add KAMCoreIICubicObservable31.increment_k011 = bound31_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable31.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht31] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound30_k111.add KAMCoreIICubicObservable31.increment_k111 = bound31_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep31.certificate.sound KAMCoreIIJetStep31.context_accepted KAMCoreIIJetStep31.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep31.certificate.context = KAMCoreIIJetStep31.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht31] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace31
