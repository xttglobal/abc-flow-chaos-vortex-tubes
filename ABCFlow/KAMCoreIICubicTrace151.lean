/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace143
import ABCFlow.KAMCoreIICubicObservable144
import ABCFlow.KAMCoreIICubicObservable145
import ABCFlow.KAMCoreIICubicObservable146
import ABCFlow.KAMCoreIICubicObservable147
import ABCFlow.KAMCoreIICubicObservable148
import ABCFlow.KAMCoreIICubicObservable149
import ABCFlow.KAMCoreIICubicObservable150
import ABCFlow.KAMCoreIICubicObservable151
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace151
open FramedCubicObservable
def bound144_k000 : RationalInterval := ⟨(-4077988126951003720062034062426727/1267650600228229401496703205376),(-4077968068261559761702767191515701/1267650600228229401496703205376)⟩
def bound144_k001 : RationalInterval := ⟨(5475137886298038727911014227136849/1267650600228229401496703205376),(5475172932294461214043694709741433/1267650600228229401496703205376)⟩
def bound144_k011 : RationalInterval := ⟨(-314393995164794108764774781487685/158456325028528675187087900672),(-2515124307337171765911417327166299/1267650600228229401496703205376)⟩
def bound144_k111 : RationalInterval := ⟨(-1180918778468628285793813366996371/1267650600228229401496703205376),(-590452701478656166174206175008899/633825300114114700748351602688)⟩
def bound145_k000 : RationalInterval := ⟨(-3718537587044417073721152793559655/1267650600228229401496703205376),(-3718516495621522044021170736325173/1267650600228229401496703205376)⟩
def bound145_k001 : RationalInterval := ⟨(5086041374508793605213096997179729/1267650600228229401496703205376),(5086078108422087309815237239773049/1267650600228229401496703205376)⟩
def bound145_k011 : RationalInterval := ⟨(-307504143946582834803310354303557/158456325028528675187087900672),(-2460004177916036062114861971120987/1267650600228229401496703205376)⟩
def bound145_k111 : RationalInterval := ⟨(-962572857127748204028435566067091/1267650600228229401496703205376),(-481279415888503672206670560548995/633825300114114700748351602688)⟩
def bound146_k000 : RationalInterval := ⟨(-3332140141259853494390452070466151/1267650600228229401496703205376),(-3332118053187299921004974034510389/1267650600228229401496703205376)⟩
def bound146_k001 : RationalInterval := ⟨(4635664789979235107669553081110865/1267650600228229401496703205376),(4635703176849082239543617373476729/1267650600228229401496703205376)⟩
def bound146_k011 : RationalInterval := ⟨(-292533226020072644953296254339653/158456325028528675187087900672),(-2340235581036882636880513853268827/1267650600228229401496703205376)⟩
def bound146_k111 : RationalInterval := ⟨(-775136757632238069040560129080723/1267650600228229401496703205376),(-387561068775926981178796051585155/633825300114114700748351602688)⟩
def bound147_k000 : RationalInterval := ⟨(-2932884793383619477488943473443431/1267650600228229401496703205376),(-2932861763512435387476360818450997/1267650600228229401496703205376)⟩
def bound147_k001 : RationalInterval := ⟨(4144503375853451143063585548292433/1267650600228229401496703205376),(4144543350411328177879424856364921/1267650600228229401496703205376)⟩
def bound147_k011 : RationalInterval := ⟨(-270941907914206263398457905842757/158456325028528675187087900672),(-2167503860587696676544525511926619/1267650600228229401496703205376)⟩
def bound147_k111 : RationalInterval := ⟨(-620078931049592431556477630446995/1267650600228229401496703205376),(-310031890760692046463455608494211/633825300114114700748351602688)⟩
def bound148_k000 : RationalInterval := ⟨(-2533005793631502007506710446817895/1267650600228229401496703205376),(-2532981890611169378357815459832373/1267650600228229401496703205376)⟩
def bound148_k001 : RationalInterval := ⟨(3631505844705372125940263221875025/1267650600228229401496703205376),(3631547318020546219875706264491897/1267650600228229401496703205376)⟩
def bound148_k011 : RationalInterval := ⟨(-244278993481297020601569971079749/158456325028528675187087900672),(-1954199453743090655331339718337371/1267650600228229401496703205376)⟩
def bound148_k111 : RationalInterval := ⟨(-496853456720325928454075100069267/1267650600228229401496703205376),(-248418923545015774764902557997187/633825300114114700748351602688)⟩
def bound149_k000 : RationalInterval := ⟨(-2142409053942581654585507898016359/1267650600228229401496703205376),(-2142384328453767011836749774971445/1267650600228229401496703205376)⟩
def bound149_k001 : RationalInterval := ⟨(3113019328194367573865976376217937/1267650600228229401496703205376),(3113062192970344168794389794658169/1267650600228229401496703205376)⟩
def bound149_k011 : RationalInterval := ⟨(-214045748761802057826073163663941/158456325028528675187087900672),(-1712332491756838272583150172349275/1267650600228229401496703205376)⟩
def bound149_k111 : RationalInterval := ⟨(-403399713740000075160673902820755/1267650600228229401496703205376),(-201691856483387598324193563039875/633825300114114700748351602688)⟩
def bound150_k000 : RationalInterval := ⟨(-1768545240941000422674086187319911/1267650600228229401496703205376),(-1768519741596115581710076162728501/1267650600228229401496703205376)⟩
def bound150_k001 : RationalInterval := ⟨(2602256143067726627703726525272401/1267650600228229401496703205376),(2602300279974095507416323082295161/1267650600228229401496703205376)⟩
def bound150_k011 : RationalInterval := ⟨(-181598825215564600649681443555909/158456325028528675187087900672),(-1452756186422003264710960465552219/1267650600228229401496703205376)⟩
def bound150_k111 : RationalInterval := ⟨(-336668675056196797525208465309075/1267650600228229401496703205376),(-168326174213611912692805570713731/633825300114114700748351602688)⟩
def bound151_k000 : RationalInterval := ⟨(-1416544099024906396601567214387815/1267650600228229401496703205376),(-1416517886127073698633190372926005/1267650600228229401496703205376)⟩
def bound151_k001 : RationalInterval := ⟨(2109199548738195910589096978960721/1267650600228229401496703205376),(2109244832319208643795445848086393/1267650600228229401496703205376)⟩
def bound151_k011 : RationalInterval := ⟨(-148093272546130045121859390081605/158456325028528675187087900672),(-1184710933146451958196819734799195/1267650600228229401496703205376)⟩
def bound151_k111 : RationalInterval := ⟨(-293098980030238373346230963961235/1267650600228229401496703205376),(-146541193329838332513923279149187/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state152.MemAt ξ (coverFlow (19/2) y) ∧
    KAMCoreIIJetStep151.output.Mem KAMCoreIIC0.Family.state152.remainderFrame (SourceJet3.actual (19/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable151.weight_k000 KAMCoreIIJetStep151.context.step.inverse)
      (SourceJet3.actual (19/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound151_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable151.weight_k001 KAMCoreIIJetStep151.context.step.inverse)
      (SourceJet3.actual (19/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound151_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable151.weight_k011 KAMCoreIIJetStep151.context.step.inverse)
      (SourceJet3.actual (19/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound151_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable151.weight_k111 KAMCoreIIJetStep151.context.step.inverse)
      (SourceJet3.actual (19/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound151_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace143.actual_bounds hy
  have ht144 : (KAMCoreIIJetStep144.context.step.position.time : ℝ)+(9/1)=(145/16) := by
    change (((1/16) : ℚ) : ℝ)+(9/1)=(145/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable144.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht144] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace143.bound143_k000.add KAMCoreIICubicObservable144.increment_k000 = bound144_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable144.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht144] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace143.bound143_k001.add KAMCoreIICubicObservable144.increment_k001 = bound144_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable144.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht144] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace143.bound143_k011.add KAMCoreIICubicObservable144.increment_k011 = bound144_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable144.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht144] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace143.bound143_k111.add KAMCoreIICubicObservable144.increment_k111 = bound144_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep144.certificate.sound KAMCoreIIJetStep144.context_accepted KAMCoreIIJetStep144.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep144.certificate.context = KAMCoreIIJetStep144.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht144] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht145 : (KAMCoreIIJetStep145.context.step.position.time : ℝ)+(145/16)=(73/8) := by
    change (((1/16) : ℚ) : ℝ)+(145/16)=(73/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable145.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht145] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound144_k000.add KAMCoreIICubicObservable145.increment_k000 = bound145_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable145.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht145] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound144_k001.add KAMCoreIICubicObservable145.increment_k001 = bound145_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable145.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht145] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound144_k011.add KAMCoreIICubicObservable145.increment_k011 = bound145_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable145.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht145] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound144_k111.add KAMCoreIICubicObservable145.increment_k111 = bound145_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep145.certificate.sound KAMCoreIIJetStep145.context_accepted KAMCoreIIJetStep145.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep145.certificate.context = KAMCoreIIJetStep145.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht145] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht146 : (KAMCoreIIJetStep146.context.step.position.time : ℝ)+(73/8)=(147/16) := by
    change (((1/16) : ℚ) : ℝ)+(73/8)=(147/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable146.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht146] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound145_k000.add KAMCoreIICubicObservable146.increment_k000 = bound146_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable146.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht146] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound145_k001.add KAMCoreIICubicObservable146.increment_k001 = bound146_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable146.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht146] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound145_k011.add KAMCoreIICubicObservable146.increment_k011 = bound146_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable146.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht146] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound145_k111.add KAMCoreIICubicObservable146.increment_k111 = bound146_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep146.certificate.sound KAMCoreIIJetStep146.context_accepted KAMCoreIIJetStep146.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep146.certificate.context = KAMCoreIIJetStep146.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht146] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht147 : (KAMCoreIIJetStep147.context.step.position.time : ℝ)+(147/16)=(37/4) := by
    change (((1/16) : ℚ) : ℝ)+(147/16)=(37/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable147.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht147] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound146_k000.add KAMCoreIICubicObservable147.increment_k000 = bound147_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable147.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht147] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound146_k001.add KAMCoreIICubicObservable147.increment_k001 = bound147_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable147.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht147] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound146_k011.add KAMCoreIICubicObservable147.increment_k011 = bound147_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable147.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht147] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound146_k111.add KAMCoreIICubicObservable147.increment_k111 = bound147_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep147.certificate.sound KAMCoreIIJetStep147.context_accepted KAMCoreIIJetStep147.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep147.certificate.context = KAMCoreIIJetStep147.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht147] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht148 : (KAMCoreIIJetStep148.context.step.position.time : ℝ)+(37/4)=(149/16) := by
    change (((1/16) : ℚ) : ℝ)+(37/4)=(149/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable148.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht148] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound147_k000.add KAMCoreIICubicObservable148.increment_k000 = bound148_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable148.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht148] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound147_k001.add KAMCoreIICubicObservable148.increment_k001 = bound148_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable148.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht148] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound147_k011.add KAMCoreIICubicObservable148.increment_k011 = bound148_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable148.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht148] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound147_k111.add KAMCoreIICubicObservable148.increment_k111 = bound148_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep148.certificate.sound KAMCoreIIJetStep148.context_accepted KAMCoreIIJetStep148.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep148.certificate.context = KAMCoreIIJetStep148.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht148] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht149 : (KAMCoreIIJetStep149.context.step.position.time : ℝ)+(149/16)=(75/8) := by
    change (((1/16) : ℚ) : ℝ)+(149/16)=(75/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable149.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht149] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound148_k000.add KAMCoreIICubicObservable149.increment_k000 = bound149_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable149.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht149] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound148_k001.add KAMCoreIICubicObservable149.increment_k001 = bound149_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable149.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht149] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound148_k011.add KAMCoreIICubicObservable149.increment_k011 = bound149_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable149.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht149] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound148_k111.add KAMCoreIICubicObservable149.increment_k111 = bound149_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep149.certificate.sound KAMCoreIIJetStep149.context_accepted KAMCoreIIJetStep149.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep149.certificate.context = KAMCoreIIJetStep149.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht149] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht150 : (KAMCoreIIJetStep150.context.step.position.time : ℝ)+(75/8)=(151/16) := by
    change (((1/16) : ℚ) : ℝ)+(75/8)=(151/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable150.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht150] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound149_k000.add KAMCoreIICubicObservable150.increment_k000 = bound150_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable150.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht150] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound149_k001.add KAMCoreIICubicObservable150.increment_k001 = bound150_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable150.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht150] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound149_k011.add KAMCoreIICubicObservable150.increment_k011 = bound150_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable150.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht150] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound149_k111.add KAMCoreIICubicObservable150.increment_k111 = bound150_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep150.certificate.sound KAMCoreIIJetStep150.context_accepted KAMCoreIIJetStep150.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep150.certificate.context = KAMCoreIIJetStep150.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht150] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht151 : (KAMCoreIIJetStep151.context.step.position.time : ℝ)+(151/16)=(19/2) := by
    change (((1/16) : ℚ) : ℝ)+(151/16)=(19/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable151.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht151] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound150_k000.add KAMCoreIICubicObservable151.increment_k000 = bound151_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable151.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht151] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound150_k001.add KAMCoreIICubicObservable151.increment_k001 = bound151_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable151.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht151] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound150_k011.add KAMCoreIICubicObservable151.increment_k011 = bound151_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable151.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht151] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound150_k111.add KAMCoreIICubicObservable151.increment_k111 = bound151_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep151.certificate.sound KAMCoreIIJetStep151.context_accepted KAMCoreIIJetStep151.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep151.certificate.context = KAMCoreIIJetStep151.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht151] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace151
