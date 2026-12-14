/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace39
import ABCFlow.KAMCoreIICubicObservable40
import ABCFlow.KAMCoreIICubicObservable41
import ABCFlow.KAMCoreIICubicObservable42
import ABCFlow.KAMCoreIICubicObservable43
import ABCFlow.KAMCoreIICubicObservable44
import ABCFlow.KAMCoreIICubicObservable45
import ABCFlow.KAMCoreIICubicObservable46
import ABCFlow.KAMCoreIICubicObservable47
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace47
open FramedCubicObservable
def bound40_k000 : RationalInterval := ⟨(-6265618749836633467794811601511/1267650600228229401496703205376),(-6265618407349908084458008732213/1267650600228229401496703205376)⟩
def bound40_k001 : RationalInterval := ⟨(-1127285046547664885494624136879/1267650600228229401496703205376),(-1127282020473965770845380274311/1267650600228229401496703205376)⟩
def bound40_k011 : RationalInterval := ⟨(10888164114940852526347006440891/158456325028528675187087900672),(87105322975342242018184703007909/1267650600228229401496703205376)⟩
def bound40_k111 : RationalInterval := ⟨(-230021715290359482674052122705299/1267650600228229401496703205376),(-115010850994878036944063570434179/633825300114114700748351602688)⟩
def bound41_k000 : RationalInterval := ⟨(-6547873774860890598530239251047/1267650600228229401496703205376),(-6547873392194850779644819268149/1267650600228229401496703205376)⟩
def bound41_k001 : RationalInterval := ⟨(-3253756303906332836736252358319/1267650600228229401496703205376),(-3253752973293029966206807173255/1267650600228229401496703205376)⟩
def bound41_k011 : RationalInterval := ⟨(12282327278873462322097220679099/158456325028528675187087900672),(98258629104031929259171579452581/1267650600228229401496703205376)⟩
def bound41_k111 : RationalInterval := ⟨(-247622499526110618221061843352979/1267650600228229401496703205376),(-123811242697110990787992510322819/633825300114114700748351602688)⟩
def bound42_k000 : RationalInterval := ⟨(-6842719245908656786236505408103/1267650600228229401496703205376),(-6842718815510513755123013771829/1267650600228229401496703205376)⟩
def bound42_k001 : RationalInterval := ⟨(-5858460833752916100618688245423/1267650600228229401496703205376),(-5858457148964432857875065727111/1267650600228229401496703205376)⟩
def bound42_k011 : RationalInterval := ⟨(13917282196747744525591778096571/158456325028528675187087900672),(111338269378984520528549757607077/1267650600228229401496703205376)⟩
def bound42_k111 : RationalInterval := ⟨(-267630823067666270263713377189267/1267650600228229401496703205376),(-133815403988609547511462831118467/633825300114114700748351602688)⟩
def bound43_k000 : RationalInterval := ⟨(-7148807239598262604391286915687/1267650600228229401496703205376),(-7148806752207750836047528714805/1267650600228229401496703205376)⟩
def bound43_k001 : RationalInterval := ⟨(-9049437189651386695453789499055/1267650600228229401496703205376),(-9049433086187529505265935575175/1267650600228229401496703205376)⟩
def bound43_k011 : RationalInterval := ⟨(15839996620007987147737225950651/158456325028528675187087900672),(126719985872414131956956262325413/1267650600228229401496703205376)⟩
def bound43_k111 : RationalInterval := ⟨(-290468285162627661736944176364947/1267650600228229401496703205376),(-145234134481898746266888295471235/633825300114114700748351602688)⟩
def bound44_k000 : RationalInterval := ⟨(-7462785982695229881120128844391/1267650600228229401496703205376),(-7462785426908802773479780639285/1267650600228229401496703205376)⟩
def bound44_k001 : RationalInterval := ⟨(-12961600334429589045937221512879/1267650600228229401496703205376),(-12961595718655837911660059027591/1267650600228229401496703205376)⟩
def bound44_k011 : RationalInterval := ⟨(18106985077832419131887983457723/158456325028528675187087900672),(144855894855050523294285588094117/1267650600228229401496703205376)⟩
def bound44_k111 : RationalInterval := ⟨(-316633613134855351806748078800275/1267650600228229401496703205376),(-158316797825464648972045379754115/633825300114114700748351602688)⟩
def bound45_k000 : RationalInterval := ⟨(-7778273527975511239837326066279/1267650600228229401496703205376),(-7778272888420113450472690278965/1267650600228229401496703205376)⟩
def bound45_k001 : RationalInterval := ⟨(-17763552296982824947672358432431/1267650600228229401496703205376),(-17763547051977951322611715008647/1267650600228229401496703205376)⟩
def bound45_k011 : RationalInterval := ⟨(20786215656326152009609003070907/158456325028528675187087900672),(166289741061548228621619632823461/1267650600228229401496703205376)⟩
def bound45_k111 : RationalInterval := ⟨(-346715043019863534957246532189587/1267650600228229401496703205376),(-173357512021055461316776434129027/633825300114114700748351602688)⟩
def bound46_k000 : RationalInterval := ⟨(-8084376616964375203331146334823/1267650600228229401496703205376),(-8084375871716051400638420869685/1267650600228229401496703205376)⟩
def bound46_k001 : RationalInterval := ⟨(-23666303665175470514424563740335/1267650600228229401496703205376),(-23666297644611829955384028031111/1267650600228229401496703205376)⟩
def bound46_k011 : RationalInterval := ⟨(23959410213854348856231574828475/158456325028528675187087900672),(191675299415111874553505772493989/1267650600228229401496703205376)⟩
def bound46_k111 : RationalInterval := ⟨(-381404431373228130634735173926291/1267650600228229401496703205376),(-190702205327422103140161020024963/633825300114114700748351602688)⟩
def bound47_k000 : RationalInterval := ⟨(-8363567190469057076104957084263/1267650600228229401496703205376),(-8363566311336570629437519684149/1267650600228229401496703205376)⟩
def bound47_k001 : RationalInterval := ⟨(-30934483467179009093356567244463/1267650600228229401496703205376),(-30934476487606037630303862122631/1267650600228229401496703205376)⟩
def bound47_k011 : RationalInterval := ⟨(27724819109740289338553601291707/158456325028528675187087900672),(221798572859210146638567907024037/1267650600228229401496703205376)⟩
def bound47_k111 : RationalInterval := ⟨(-421513249203175017238798908947859/1267650600228229401496703205376),(-210756613226088899062981940533379/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state48.MemAt ξ (coverFlow (3/1) y) ∧
    KAMCoreIIJetStep47.output.Mem KAMCoreIIC0.Family.state48.remainderFrame (SourceJet3.actual (3/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable47.weight_k000 KAMCoreIIJetStep47.context.step.inverse)
      (SourceJet3.actual (3/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound47_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable47.weight_k001 KAMCoreIIJetStep47.context.step.inverse)
      (SourceJet3.actual (3/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound47_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable47.weight_k011 KAMCoreIIJetStep47.context.step.inverse)
      (SourceJet3.actual (3/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound47_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable47.weight_k111 KAMCoreIIJetStep47.context.step.inverse)
      (SourceJet3.actual (3/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound47_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace39.actual_bounds hy
  have ht40 : (KAMCoreIIJetStep40.context.step.position.time : ℝ)+(5/2)=(41/16) := by
    change (((1/16) : ℚ) : ℝ)+(5/2)=(41/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable40.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht40] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace39.bound39_k000.add KAMCoreIICubicObservable40.increment_k000 = bound40_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable40.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht40] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace39.bound39_k001.add KAMCoreIICubicObservable40.increment_k001 = bound40_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable40.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht40] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace39.bound39_k011.add KAMCoreIICubicObservable40.increment_k011 = bound40_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable40.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht40] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace39.bound39_k111.add KAMCoreIICubicObservable40.increment_k111 = bound40_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep40.certificate.sound KAMCoreIIJetStep40.context_accepted KAMCoreIIJetStep40.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep40.certificate.context = KAMCoreIIJetStep40.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht40] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht41 : (KAMCoreIIJetStep41.context.step.position.time : ℝ)+(41/16)=(21/8) := by
    change (((1/16) : ℚ) : ℝ)+(41/16)=(21/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable41.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht41] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound40_k000.add KAMCoreIICubicObservable41.increment_k000 = bound41_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable41.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht41] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound40_k001.add KAMCoreIICubicObservable41.increment_k001 = bound41_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable41.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht41] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound40_k011.add KAMCoreIICubicObservable41.increment_k011 = bound41_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable41.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht41] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound40_k111.add KAMCoreIICubicObservable41.increment_k111 = bound41_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep41.certificate.sound KAMCoreIIJetStep41.context_accepted KAMCoreIIJetStep41.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep41.certificate.context = KAMCoreIIJetStep41.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht41] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht42 : (KAMCoreIIJetStep42.context.step.position.time : ℝ)+(21/8)=(43/16) := by
    change (((1/16) : ℚ) : ℝ)+(21/8)=(43/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable42.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht42] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound41_k000.add KAMCoreIICubicObservable42.increment_k000 = bound42_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable42.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht42] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound41_k001.add KAMCoreIICubicObservable42.increment_k001 = bound42_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable42.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht42] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound41_k011.add KAMCoreIICubicObservable42.increment_k011 = bound42_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable42.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht42] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound41_k111.add KAMCoreIICubicObservable42.increment_k111 = bound42_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep42.certificate.sound KAMCoreIIJetStep42.context_accepted KAMCoreIIJetStep42.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep42.certificate.context = KAMCoreIIJetStep42.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht42] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht43 : (KAMCoreIIJetStep43.context.step.position.time : ℝ)+(43/16)=(11/4) := by
    change (((1/16) : ℚ) : ℝ)+(43/16)=(11/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable43.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht43] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound42_k000.add KAMCoreIICubicObservable43.increment_k000 = bound43_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable43.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht43] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound42_k001.add KAMCoreIICubicObservable43.increment_k001 = bound43_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable43.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht43] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound42_k011.add KAMCoreIICubicObservable43.increment_k011 = bound43_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable43.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht43] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound42_k111.add KAMCoreIICubicObservable43.increment_k111 = bound43_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep43.certificate.sound KAMCoreIIJetStep43.context_accepted KAMCoreIIJetStep43.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep43.certificate.context = KAMCoreIIJetStep43.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht43] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht44 : (KAMCoreIIJetStep44.context.step.position.time : ℝ)+(11/4)=(45/16) := by
    change (((1/16) : ℚ) : ℝ)+(11/4)=(45/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable44.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht44] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound43_k000.add KAMCoreIICubicObservable44.increment_k000 = bound44_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable44.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht44] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound43_k001.add KAMCoreIICubicObservable44.increment_k001 = bound44_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable44.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht44] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound43_k011.add KAMCoreIICubicObservable44.increment_k011 = bound44_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable44.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht44] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound43_k111.add KAMCoreIICubicObservable44.increment_k111 = bound44_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep44.certificate.sound KAMCoreIIJetStep44.context_accepted KAMCoreIIJetStep44.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep44.certificate.context = KAMCoreIIJetStep44.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht44] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht45 : (KAMCoreIIJetStep45.context.step.position.time : ℝ)+(45/16)=(23/8) := by
    change (((1/16) : ℚ) : ℝ)+(45/16)=(23/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable45.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht45] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound44_k000.add KAMCoreIICubicObservable45.increment_k000 = bound45_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable45.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht45] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound44_k001.add KAMCoreIICubicObservable45.increment_k001 = bound45_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable45.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht45] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound44_k011.add KAMCoreIICubicObservable45.increment_k011 = bound45_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable45.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht45] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound44_k111.add KAMCoreIICubicObservable45.increment_k111 = bound45_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep45.certificate.sound KAMCoreIIJetStep45.context_accepted KAMCoreIIJetStep45.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep45.certificate.context = KAMCoreIIJetStep45.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht45] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht46 : (KAMCoreIIJetStep46.context.step.position.time : ℝ)+(23/8)=(47/16) := by
    change (((1/16) : ℚ) : ℝ)+(23/8)=(47/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable46.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht46] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound45_k000.add KAMCoreIICubicObservable46.increment_k000 = bound46_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable46.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht46] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound45_k001.add KAMCoreIICubicObservable46.increment_k001 = bound46_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable46.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht46] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound45_k011.add KAMCoreIICubicObservable46.increment_k011 = bound46_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable46.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht46] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound45_k111.add KAMCoreIICubicObservable46.increment_k111 = bound46_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep46.certificate.sound KAMCoreIIJetStep46.context_accepted KAMCoreIIJetStep46.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep46.certificate.context = KAMCoreIIJetStep46.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht46] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht47 : (KAMCoreIIJetStep47.context.step.position.time : ℝ)+(47/16)=(3/1) := by
    change (((1/16) : ℚ) : ℝ)+(47/16)=(3/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable47.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht47] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound46_k000.add KAMCoreIICubicObservable47.increment_k000 = bound47_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable47.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht47] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound46_k001.add KAMCoreIICubicObservable47.increment_k001 = bound47_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable47.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht47] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound46_k011.add KAMCoreIICubicObservable47.increment_k011 = bound47_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable47.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht47] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound46_k111.add KAMCoreIICubicObservable47.increment_k111 = bound47_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep47.certificate.sound KAMCoreIIJetStep47.context_accepted KAMCoreIIJetStep47.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep47.certificate.context = KAMCoreIIJetStep47.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht47] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace47
