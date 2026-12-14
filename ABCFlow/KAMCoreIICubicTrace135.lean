/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace127
import ABCFlow.KAMCoreIICubicObservable128
import ABCFlow.KAMCoreIICubicObservable129
import ABCFlow.KAMCoreIICubicObservable130
import ABCFlow.KAMCoreIICubicObservable131
import ABCFlow.KAMCoreIICubicObservable132
import ABCFlow.KAMCoreIICubicObservable133
import ABCFlow.KAMCoreIICubicObservable134
import ABCFlow.KAMCoreIICubicObservable135
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace135
open FramedCubicObservable
def bound128_k000 : RationalInterval := ⟨(-1842001716533978256510273176552039/1267650600228229401496703205376),(-1841997313525515214962401845568053/1267650600228229401496703205376)⟩
def bound128_k001 : RationalInterval := ⟨(585522264561399248964505142710609/1267650600228229401496703205376),(585531363155913973173496352216953/1267650600228229401496703205376)⟩
def bound128_k011 : RationalInterval := ⟨(288909897935645560522087917614523/158456325028528675187087900672),(2311289006999617983239613252132005/1267650600228229401496703205376)⟩
def bound128_k111 : RationalInterval := ⟨(-3114294904769519258438686787665299/1267650600228229401496703205376),(-1557144888908048169534504328026243/633825300114114700748351602688)⟩
def bound129_k000 : RationalInterval := ⟨(-2162145415610221727251942308397671/1267650600228229401496703205376),(-2162140467555239690741664383361589/1267650600228229401496703205376)⟩
def bound129_k001 : RationalInterval := ⟨(1005153925530910724864214010319185/1267650600228229401496703205376),(1005163687875454745035930614765433/1267650600228229401496703205376)⟩
def bound129_k011 : RationalInterval := ⟨(267428728538336982948106186978747/158456325028528675187087900672),(2139440075037858058308268914138277/1267650600228229401496703205376)⟩
def bound129_k111 : RationalInterval := ⟨(-3232742809237685429186603481202067/1267650600228229401496703205376),(-1616368710917732306945944762767491/633825300114114700748351602688)⟩
def bound130_k000 : RationalInterval := ⟨(-2506086431849641658591770221822567/1267650600228229401496703205376),(-2506080843810900034773593943302709/1267650600228229401496703205376)⟩
def bound130_k001 : RationalInterval := ⟨(1475580490116093383047452231356753/1267650600228229401496703205376),(1475591077666390264742626489669497/1267650600228229401496703205376)⟩
def bound130_k011 : RationalInterval := ⟨(239678167275303515966081185019323/158456325028528675187087900672),(1917436082015710868752197883026597/1267650600228229401496703205376)⟩
def bound130_k111 : RationalInterval := ⟨(-3330234076315459792432147450461587/1267650600228229401496703205376),(-1665114203439556891745593210493059/633825300114114700748351602688)⟩
def bound131_k000 : RationalInterval := ⟨(-2867595737390583361505936471835239/1267650600228229401496703205376),(-2867589415266720025167875599622709/1267650600228229401496703205376)⟩
def bound131_k001 : RationalInterval := ⟨(1991202934648101770230380731978065/1267650600228229401496703205376),(1991214524867807400536285691647865/1267650600228229401496703205376)⟩
def bound131_k011 : RationalInterval := ⟨(205480058843179459382346439652795/158456325028528675187087900672),(1643851797982791483466864524287141/1267650600228229401496703205376)⟩
def bound131_k111 : RationalInterval := ⟨(-3400719017673964097697172197113235/1267650600228229401496703205376),(-1700356525755264327213638222141571/633825300114114700748351602688)⟩
def bound132_k000 : RationalInterval := ⟨(-3238020950529510892221946622460519/1267650600228229401496703205376),(-3238013808436277395000980752163381/1267650600228229401496703205376)⟩
def bound132_k001 : RationalInterval := ⟨(2542718182180274581539240763609425/1267650600228229401496703205376),(2542730957018093967904521304283001/1267650600228229401496703205376)⟩
def bound132_k011 : RationalInterval := ⟨(164951422341733117717692864460219/158456325028528675187087900672),(1319623385571870840021316263763109/1267650600228229401496703205376)⟩
def bound132_k111 : RationalInterval := ⟨(-3438168082765384208639987962248595/1267650600228229401496703205376),(-1719080907487853661709806088804483/633825300114114700748351602688)⟩
def bound133_k000 : RationalInterval := ⟨(-3606278454236910400266412659917415/1267650600228229401496703205376),(-3606270408980161970048145188315701/1267650600228229401496703205376)⟩
def bound133_k001 : RationalInterval := ⟨(3116796287433279492908362180481361/1267650600228229401496703205376),(3116810437271350522775497895188345/1267650600228229401496703205376)⟩
def bound133_k011 : RationalInterval := ⟨(118579739845141514518507438142907/158456325028528675187087900672),(948650713760086392738557036879013/1267650600228229401496703205376)⟩
def bound133_k111 : RationalInterval := ⟨(-3437060678208311341811880313126291/1267650600228229401496703205376),(-1718527053315954597903328602282115/633825300114114700748351602688)⟩
def bound134_k000 : RationalInterval := ⟨(-3959123067008264566105387610489447/1267650600228229401496703205376),(-3959114067366280144456422124282421/1267650600228229401496703205376)⟩
def bound134_k001 : RationalInterval := ⟨(3696112806132470736991002893111633/1267650600228229401496703205376),(3696128488794113260134357103417209/1267650600228229401496703205376)⟩
def bound134_k011 : RationalInterval := ⟨(67280354053730208448544236041659/158456325028528675187087900672),(538256524783604106590706244541605/1267650600228229401496703205376)⟩
def bound134_k111 : RationalInterval := ⟨(-3392970654297965312827876036214163/1267650600228229401496703205376),(-1696481873563606972573406363703427/633825300114114700748351602688)⟩
def bound135_k000 : RationalInterval := ⟨(-4281757682283715438121792258261607/1267650600228229401496703205376),(-4281747721769999536956371925590581/1267650600228229401496703205376)⟩
def bound135_k001 : RationalInterval := ⟨(4259866136180376930057801664975185/1267650600228229401496703205376),(4259883453681265750411393370822521/1267650600228229401496703205376)⟩
def bound135_k011 : RationalInterval := ⟨(12420045024676709913978093630907/158456325028528675187087900672),(99375057507885439580009838697637/1267650600228229401496703205376)⟩
def bound135_k111 : RationalInterval := ⟨(-3303191229781853993586956325256595/1267650600228229401496703205376),(-1651591978540970450014972600965251/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state136.MemAt ξ (coverFlow (17/2) y) ∧
    KAMCoreIIJetStep135.output.Mem KAMCoreIIC0.Family.state136.remainderFrame (SourceJet3.actual (17/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable135.weight_k000 KAMCoreIIJetStep135.context.step.inverse)
      (SourceJet3.actual (17/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound135_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable135.weight_k001 KAMCoreIIJetStep135.context.step.inverse)
      (SourceJet3.actual (17/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound135_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable135.weight_k011 KAMCoreIIJetStep135.context.step.inverse)
      (SourceJet3.actual (17/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound135_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable135.weight_k111 KAMCoreIIJetStep135.context.step.inverse)
      (SourceJet3.actual (17/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound135_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace127.actual_bounds hy
  have ht128 : (KAMCoreIIJetStep128.context.step.position.time : ℝ)+(8/1)=(129/16) := by
    change (((1/16) : ℚ) : ℝ)+(8/1)=(129/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable128.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht128] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace127.bound127_k000.add KAMCoreIICubicObservable128.increment_k000 = bound128_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable128.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht128] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace127.bound127_k001.add KAMCoreIICubicObservable128.increment_k001 = bound128_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable128.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht128] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace127.bound127_k011.add KAMCoreIICubicObservable128.increment_k011 = bound128_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable128.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht128] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace127.bound127_k111.add KAMCoreIICubicObservable128.increment_k111 = bound128_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep128.certificate.sound KAMCoreIIJetStep128.context_accepted KAMCoreIIJetStep128.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep128.certificate.context = KAMCoreIIJetStep128.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht128] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht129 : (KAMCoreIIJetStep129.context.step.position.time : ℝ)+(129/16)=(65/8) := by
    change (((1/16) : ℚ) : ℝ)+(129/16)=(65/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable129.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht129] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound128_k000.add KAMCoreIICubicObservable129.increment_k000 = bound129_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable129.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht129] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound128_k001.add KAMCoreIICubicObservable129.increment_k001 = bound129_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable129.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht129] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound128_k011.add KAMCoreIICubicObservable129.increment_k011 = bound129_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable129.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht129] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound128_k111.add KAMCoreIICubicObservable129.increment_k111 = bound129_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep129.certificate.sound KAMCoreIIJetStep129.context_accepted KAMCoreIIJetStep129.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep129.certificate.context = KAMCoreIIJetStep129.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht129] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht130 : (KAMCoreIIJetStep130.context.step.position.time : ℝ)+(65/8)=(131/16) := by
    change (((1/16) : ℚ) : ℝ)+(65/8)=(131/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable130.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht130] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound129_k000.add KAMCoreIICubicObservable130.increment_k000 = bound130_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable130.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht130] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound129_k001.add KAMCoreIICubicObservable130.increment_k001 = bound130_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable130.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht130] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound129_k011.add KAMCoreIICubicObservable130.increment_k011 = bound130_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable130.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht130] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound129_k111.add KAMCoreIICubicObservable130.increment_k111 = bound130_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep130.certificate.sound KAMCoreIIJetStep130.context_accepted KAMCoreIIJetStep130.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep130.certificate.context = KAMCoreIIJetStep130.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht130] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht131 : (KAMCoreIIJetStep131.context.step.position.time : ℝ)+(131/16)=(33/4) := by
    change (((1/16) : ℚ) : ℝ)+(131/16)=(33/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable131.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht131] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound130_k000.add KAMCoreIICubicObservable131.increment_k000 = bound131_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable131.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht131] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound130_k001.add KAMCoreIICubicObservable131.increment_k001 = bound131_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable131.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht131] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound130_k011.add KAMCoreIICubicObservable131.increment_k011 = bound131_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable131.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht131] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound130_k111.add KAMCoreIICubicObservable131.increment_k111 = bound131_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep131.certificate.sound KAMCoreIIJetStep131.context_accepted KAMCoreIIJetStep131.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep131.certificate.context = KAMCoreIIJetStep131.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht131] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht132 : (KAMCoreIIJetStep132.context.step.position.time : ℝ)+(33/4)=(133/16) := by
    change (((1/16) : ℚ) : ℝ)+(33/4)=(133/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable132.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht132] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound131_k000.add KAMCoreIICubicObservable132.increment_k000 = bound132_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable132.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht132] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound131_k001.add KAMCoreIICubicObservable132.increment_k001 = bound132_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable132.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht132] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound131_k011.add KAMCoreIICubicObservable132.increment_k011 = bound132_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable132.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht132] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound131_k111.add KAMCoreIICubicObservable132.increment_k111 = bound132_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep132.certificate.sound KAMCoreIIJetStep132.context_accepted KAMCoreIIJetStep132.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep132.certificate.context = KAMCoreIIJetStep132.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht132] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht133 : (KAMCoreIIJetStep133.context.step.position.time : ℝ)+(133/16)=(67/8) := by
    change (((1/16) : ℚ) : ℝ)+(133/16)=(67/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable133.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht133] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound132_k000.add KAMCoreIICubicObservable133.increment_k000 = bound133_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable133.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht133] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound132_k001.add KAMCoreIICubicObservable133.increment_k001 = bound133_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable133.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht133] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound132_k011.add KAMCoreIICubicObservable133.increment_k011 = bound133_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable133.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht133] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound132_k111.add KAMCoreIICubicObservable133.increment_k111 = bound133_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep133.certificate.sound KAMCoreIIJetStep133.context_accepted KAMCoreIIJetStep133.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep133.certificate.context = KAMCoreIIJetStep133.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht133] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht134 : (KAMCoreIIJetStep134.context.step.position.time : ℝ)+(67/8)=(135/16) := by
    change (((1/16) : ℚ) : ℝ)+(67/8)=(135/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable134.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht134] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound133_k000.add KAMCoreIICubicObservable134.increment_k000 = bound134_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable134.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht134] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound133_k001.add KAMCoreIICubicObservable134.increment_k001 = bound134_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable134.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht134] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound133_k011.add KAMCoreIICubicObservable134.increment_k011 = bound134_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable134.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht134] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound133_k111.add KAMCoreIICubicObservable134.increment_k111 = bound134_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep134.certificate.sound KAMCoreIIJetStep134.context_accepted KAMCoreIIJetStep134.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep134.certificate.context = KAMCoreIIJetStep134.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht134] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht135 : (KAMCoreIIJetStep135.context.step.position.time : ℝ)+(135/16)=(17/2) := by
    change (((1/16) : ℚ) : ℝ)+(135/16)=(17/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable135.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht135] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound134_k000.add KAMCoreIICubicObservable135.increment_k000 = bound135_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable135.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht135] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound134_k001.add KAMCoreIICubicObservable135.increment_k001 = bound135_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable135.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht135] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound134_k011.add KAMCoreIICubicObservable135.increment_k011 = bound135_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable135.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht135] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound134_k111.add KAMCoreIICubicObservable135.increment_k111 = bound135_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep135.certificate.sound KAMCoreIIJetStep135.context_accepted KAMCoreIIJetStep135.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep135.certificate.context = KAMCoreIIJetStep135.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht135] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace135
