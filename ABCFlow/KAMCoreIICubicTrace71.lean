/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace63
import ABCFlow.KAMCoreIICubicObservable64
import ABCFlow.KAMCoreIICubicObservable65
import ABCFlow.KAMCoreIICubicObservable66
import ABCFlow.KAMCoreIICubicObservable67
import ABCFlow.KAMCoreIICubicObservable68
import ABCFlow.KAMCoreIICubicObservable69
import ABCFlow.KAMCoreIICubicObservable70
import ABCFlow.KAMCoreIICubicObservable71
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace71
open FramedCubicObservable
def bound64_k000 : RationalInterval := ⟨(239279254930844966458228197735833/1267650600228229401496703205376),(239279295521210369269151303867851/1267650600228229401496703205376)⟩
def bound64_k001 : RationalInterval := ⟨(-1541897926452217410960344111492783/1267650600228229401496703205376),(-1541897718283218670369020637997191/1267650600228229401496703205376)⟩
def bound64_k011 : RationalInterval := ⟨(459465457351388245142936805373371/158456325028528675187087900672),(3675724012036307307580596160584869/1267650600228229401496703205376)⟩
def bound64_k111 : RationalInterval := ⟨(-3619125747669436578792819336838547/1267650600228229401496703205376),(-1809562757180733206851421152270467/633825300114114700748351602688)⟩
def bound65_k000 : RationalInterval := ⟨(321371616323046452055274158734745/1267650600228229401496703205376),(321371667788471921357292726001099/1267650600228229401496703205376)⟩
def bound65_k001 : RationalInterval := ⟨(-1898174602671057658738703520870063/1267650600228229401496703205376),(-1898174348048440738671382467307655/1267650600228229401496703205376)⟩
def bound65_k011 : RationalInterval := ⟨(537379943912610388498975531136443/158456325028528675187087900672),(4299039972961632623367860942560421/1267650600228229401496703205376)⟩
def bound65_k111 : RationalInterval := ⟨(-4083933801706321157919743291587987/1267650600228229401496703205376),(-2041966764070023799578762422835331/633825300114114700748351602688)⟩
def bound66_k000 : RationalInterval := ⟨(422111160565178125806020999167385/1267650600228229401496703205376),(422111225390833234560882565062091/1267650600228229401496703205376)⟩
def bound66_k001 : RationalInterval := ⟨(-2316183792182990480282705168543407/1267650600228229401496703205376),(-2316183480999195159865069105703047/1267650600228229401496703205376)⟩
def bound66_k011 : RationalInterval := ⟨(624170640063809346748248746554811/158456325028528675187087900672),(4993365620291934521689499330698405/1267650600228229401496703205376)⟩
def bound66_k111 : RationalInterval := ⟨(-4578770845724583298993919844318611/1267650600228229401496703205376),(-2289385263741081663272315238275203/633825300114114700748351602688)⟩
def bound67_k000 : RationalInterval := ⟨(542162718270846913586678771400089/1267650600228229401496703205376),(542162799149862909914104717254091/1267650600228229401496703205376)⟩
def bound67_k001 : RationalInterval := ⟨(-2795798564438132117699249730072239/1267650600228229401496703205376),(-2795798185871484360711023246043271/1267650600228229401496703205376)⟩
def bound67_k011 : RationalInterval := ⟨(718865566393933705131027870709179/158456325028528675187087900672),(5750925122457213344497722399415461/1267650600228229401496703205376)⟩
def bound67_k111 : RationalInterval := ⟨(-5093859413180751396942983384169875/1267650600228229401496703205376),(-2546929523013302522806040405530755/633825300114114700748351602688)⟩
def bound68_k000 : RationalInterval := ⟨(680651916216064533327308680510873/1267650600228229401496703205376),(680652015930970198814235302174155/1267650600228229401496703205376)⟩
def bound68_k001 : RationalInterval := ⟨(-3331797979115677753116637749161647/1267650600228229401496703205376),(-3331797522097776015508670965475463/1267650600228229401496703205376)⟩
def bound68_k011 : RationalInterval := ⟨(819648370445232798785112537494971/158456325028528675187087900672),(6557187659743054267138509170039973/1267650600228229401496703205376)⟩
def bound68_k111 : RationalInterval := ⟨(-5615634804448146389750382190296467/1267650600228229401496703205376),(-2807817190938751029880540920862851/633825300114114700748351602688)⟩
def bound69_k000 : RationalInterval := ⟨(834749117982517114529337653771673/1267650600228229401496703205376),(834749239220478481430650506321355/1267650600228229401496703205376)⟩
def bound69_k001 : RationalInterval := ⟨(-3912719109651578363096413705711279/1267650600228229401496703205376),(-3912718563581994245382485145151623/1267650600228229401496703205376)⟩
def bound69_k011 : RationalInterval := ⟨(923778457346921260903088140252603/158456325028528675187087900672),(7390228472220984113817320329075877/1267650600228229401496703205376)⟩
def bound69_k111 : RationalInterval := ⟨(-6126948277905589151144019678363027/1267650600228229401496703205376),(-3063473897029835498404404313512067/633825300114114700748351602688)⟩
def bound70_k000 : RationalInterval := ⟨(999462795620346112685190635240857/1267650600228229401496703205376),(999462941739858111565773165174219/1267650600228229401496703205376)⟩
def bound70_k001 : RationalInterval := ⟨(-4520379548209509893147997944786607/1267650600228229401496703205376),(-4520378899328928824134099921135751/1267650600228229401496703205376)⟩
def bound70_k011 : RationalInterval := ⟨(1027627484391416513170981285197243/158456325028528675187087900672),(8221020822119962761486525223951525/1267650600228229401496703205376)⟩
def bound70_k111 : RationalInterval := ⟨(-6607835656951708185495932561685907/1267650600228229401496703205376),(-3303917552126711922409121966774403/633825300114114700748351602688)⟩
def bound71_k000 : RationalInterval := ⟨(1167757801564704042262095779773849/1267650600228229401496703205376),(1167757976626184427043076616363467/1267650600228229401496703205376)⟩
def bound71_k001 : RationalInterval := ⟨(-5130409960566732398252123161996975/1267650600228229401496703205376),(-5130409194697022623451737115453575/1267650600228229401496703205376)⟩
def bound71_k011 : RationalInterval := ⟨(1126864634830856549815168361231803/158456325028528675187087900672),(9014918175772898963734528669015205/1267650600228229401496703205376)⟩
def bound71_k111 : RationalInterval := ⟨(-7036886346565163864663038945557907/1267650600228229401496703205376),(-3518442858710497075024333755439235/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state72.MemAt ξ (coverFlow (9/2) y) ∧
    KAMCoreIIJetStep71.output.Mem KAMCoreIIC0.Family.state72.remainderFrame (SourceJet3.actual (9/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable71.weight_k000 KAMCoreIIJetStep71.context.step.inverse)
      (SourceJet3.actual (9/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound71_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable71.weight_k001 KAMCoreIIJetStep71.context.step.inverse)
      (SourceJet3.actual (9/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound71_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable71.weight_k011 KAMCoreIIJetStep71.context.step.inverse)
      (SourceJet3.actual (9/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound71_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable71.weight_k111 KAMCoreIIJetStep71.context.step.inverse)
      (SourceJet3.actual (9/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound71_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace63.actual_bounds hy
  have ht64 : (KAMCoreIIJetStep64.context.step.position.time : ℝ)+(4/1)=(65/16) := by
    change (((1/16) : ℚ) : ℝ)+(4/1)=(65/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable64.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht64] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace63.bound63_k000.add KAMCoreIICubicObservable64.increment_k000 = bound64_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable64.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht64] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace63.bound63_k001.add KAMCoreIICubicObservable64.increment_k001 = bound64_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable64.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht64] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace63.bound63_k011.add KAMCoreIICubicObservable64.increment_k011 = bound64_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable64.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht64] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace63.bound63_k111.add KAMCoreIICubicObservable64.increment_k111 = bound64_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep64.certificate.sound KAMCoreIIJetStep64.context_accepted KAMCoreIIJetStep64.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep64.certificate.context = KAMCoreIIJetStep64.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht64] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht65 : (KAMCoreIIJetStep65.context.step.position.time : ℝ)+(65/16)=(33/8) := by
    change (((1/16) : ℚ) : ℝ)+(65/16)=(33/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable65.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht65] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound64_k000.add KAMCoreIICubicObservable65.increment_k000 = bound65_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable65.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht65] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound64_k001.add KAMCoreIICubicObservable65.increment_k001 = bound65_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable65.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht65] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound64_k011.add KAMCoreIICubicObservable65.increment_k011 = bound65_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable65.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht65] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound64_k111.add KAMCoreIICubicObservable65.increment_k111 = bound65_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep65.certificate.sound KAMCoreIIJetStep65.context_accepted KAMCoreIIJetStep65.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep65.certificate.context = KAMCoreIIJetStep65.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht65] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht66 : (KAMCoreIIJetStep66.context.step.position.time : ℝ)+(33/8)=(67/16) := by
    change (((1/16) : ℚ) : ℝ)+(33/8)=(67/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable66.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht66] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound65_k000.add KAMCoreIICubicObservable66.increment_k000 = bound66_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable66.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht66] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound65_k001.add KAMCoreIICubicObservable66.increment_k001 = bound66_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable66.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht66] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound65_k011.add KAMCoreIICubicObservable66.increment_k011 = bound66_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable66.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht66] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound65_k111.add KAMCoreIICubicObservable66.increment_k111 = bound66_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep66.certificate.sound KAMCoreIIJetStep66.context_accepted KAMCoreIIJetStep66.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep66.certificate.context = KAMCoreIIJetStep66.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht66] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht67 : (KAMCoreIIJetStep67.context.step.position.time : ℝ)+(67/16)=(17/4) := by
    change (((1/16) : ℚ) : ℝ)+(67/16)=(17/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable67.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht67] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound66_k000.add KAMCoreIICubicObservable67.increment_k000 = bound67_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable67.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht67] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound66_k001.add KAMCoreIICubicObservable67.increment_k001 = bound67_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable67.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht67] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound66_k011.add KAMCoreIICubicObservable67.increment_k011 = bound67_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable67.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht67] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound66_k111.add KAMCoreIICubicObservable67.increment_k111 = bound67_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep67.certificate.sound KAMCoreIIJetStep67.context_accepted KAMCoreIIJetStep67.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep67.certificate.context = KAMCoreIIJetStep67.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht67] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht68 : (KAMCoreIIJetStep68.context.step.position.time : ℝ)+(17/4)=(69/16) := by
    change (((1/16) : ℚ) : ℝ)+(17/4)=(69/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable68.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht68] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound67_k000.add KAMCoreIICubicObservable68.increment_k000 = bound68_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable68.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht68] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound67_k001.add KAMCoreIICubicObservable68.increment_k001 = bound68_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable68.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht68] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound67_k011.add KAMCoreIICubicObservable68.increment_k011 = bound68_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable68.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht68] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound67_k111.add KAMCoreIICubicObservable68.increment_k111 = bound68_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep68.certificate.sound KAMCoreIIJetStep68.context_accepted KAMCoreIIJetStep68.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep68.certificate.context = KAMCoreIIJetStep68.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht68] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht69 : (KAMCoreIIJetStep69.context.step.position.time : ℝ)+(69/16)=(35/8) := by
    change (((1/16) : ℚ) : ℝ)+(69/16)=(35/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable69.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht69] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound68_k000.add KAMCoreIICubicObservable69.increment_k000 = bound69_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable69.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht69] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound68_k001.add KAMCoreIICubicObservable69.increment_k001 = bound69_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable69.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht69] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound68_k011.add KAMCoreIICubicObservable69.increment_k011 = bound69_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable69.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht69] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound68_k111.add KAMCoreIICubicObservable69.increment_k111 = bound69_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep69.certificate.sound KAMCoreIIJetStep69.context_accepted KAMCoreIIJetStep69.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep69.certificate.context = KAMCoreIIJetStep69.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht69] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht70 : (KAMCoreIIJetStep70.context.step.position.time : ℝ)+(35/8)=(71/16) := by
    change (((1/16) : ℚ) : ℝ)+(35/8)=(71/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable70.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht70] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound69_k000.add KAMCoreIICubicObservable70.increment_k000 = bound70_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable70.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht70] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound69_k001.add KAMCoreIICubicObservable70.increment_k001 = bound70_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable70.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht70] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound69_k011.add KAMCoreIICubicObservable70.increment_k011 = bound70_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable70.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht70] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound69_k111.add KAMCoreIICubicObservable70.increment_k111 = bound70_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep70.certificate.sound KAMCoreIIJetStep70.context_accepted KAMCoreIIJetStep70.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep70.certificate.context = KAMCoreIIJetStep70.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht70] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht71 : (KAMCoreIIJetStep71.context.step.position.time : ℝ)+(71/16)=(9/2) := by
    change (((1/16) : ℚ) : ℝ)+(71/16)=(9/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable71.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht71] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound70_k000.add KAMCoreIICubicObservable71.increment_k000 = bound71_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable71.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht71] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound70_k001.add KAMCoreIICubicObservable71.increment_k001 = bound71_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable71.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht71] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound70_k011.add KAMCoreIICubicObservable71.increment_k011 = bound71_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable71.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht71] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound70_k111.add KAMCoreIICubicObservable71.increment_k111 = bound71_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep71.certificate.sound KAMCoreIIJetStep71.context_accepted KAMCoreIIJetStep71.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep71.certificate.context = KAMCoreIIJetStep71.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht71] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace71
