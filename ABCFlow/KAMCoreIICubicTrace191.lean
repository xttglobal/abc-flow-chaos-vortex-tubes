/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace183
import ABCFlow.KAMCoreIICubicObservable184
import ABCFlow.KAMCoreIICubicObservable185
import ABCFlow.KAMCoreIICubicObservable186
import ABCFlow.KAMCoreIICubicObservable187
import ABCFlow.KAMCoreIICubicObservable188
import ABCFlow.KAMCoreIICubicObservable189
import ABCFlow.KAMCoreIICubicObservable190
import ABCFlow.KAMCoreIICubicObservable191
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace191
open FramedCubicObservable
def bound184_k000 : RationalInterval := ⟨(749688509899205049723603422723481/1267650600228229401496703205376),(749745262510148028044629883624907/1267650600228229401496703205376)⟩
def bound184_k001 : RationalInterval := ⟨(-1337066912438707498462033568706223/1267650600228229401496703205376),(-1336970757976346768877068626552967/1267650600228229401496703205376)⟩
def bound184_k011 : RationalInterval := ⟨(157117019549144633393573727499707/158456325028528675187087900672),(1257005121033685562417150567668901/1267650600228229401496703205376)⟩
def bound184_k111 : RationalInterval := ⟨(-658967221340583992706711721770387/1267650600228229401496703205376),(-329471113862251578287131698976899/633825300114114700748351602688)⟩
def bound185_k000 : RationalInterval := ⟨(543203210702069497699976637758873/1267650600228229401496703205376),(543262455161691451178431100886475/1267650600228229401496703205376)⟩
def bound185_k001 : RationalInterval := ⟨(-965904366157794460369429277290159/1267650600228229401496703205376),(-965803693614667234725688073644167/1267650600228229401496703205376)⟩
def bound185_k011 : RationalInterval := ⟨(120347549709984636435935720568251/158456325028528675187087900672),(962852451590948249112430067604645/1267650600228229401496703205376)⟩
def bound185_k111 : RationalInterval := ⟨(-583680157957527472779240187788691/1267650600228229401496703205376),(-291827250658759616917463223294083/633825300114114700748351602688)⟩
def bound186_k000 : RationalInterval := ⟨(298159903706494333025063239597465/1267650600228229401496703205376),(298221886892385800319113174851019/1267650600228229401496703205376)⟩
def bound186_k001 : RationalInterval := ⟨(-523892681722010912314220184710831/1267650600228229401496703205376),(-523787035258614842992443002316935/1267650600228229401496703205376)⟩
def bound186_k011 : RationalInterval := ⟨(76364374148372188621074749650363/158456325028528675187087900672),(610990456331516651937178677435557/1267650600228229401496703205376)⟩
def bound186_k111 : RationalInterval := ⟨(-492314368584107453341561393151379/1267650600228229401496703205376),(-246143986517191311057866665023619/633825300114114700748351602688)⟩
def bound187_k000 : RationalInterval := ⟨(9651766593609984196748499402137/1267650600228229401496703205376),(9716746285236218809802884783563/1267650600228229401496703205376)⟩
def bound187_k001 : RationalInterval := ⟨(-2467999669130598713077250502319/1267650600228229401496703205376),(-2356901822350975969313554819207/1267650600228229401496703205376)⟩
def bound187_k011 : RationalInterval := ⟨(24326391996330244382668496762299/158456325028528675187087900672),(194690345722613351915396018494629/1267650600228229401496703205376)⟩
def bound187_k111 : RationalInterval := ⟨(-383175811705088632565705418374547/1267650600228229401496703205376),(-191574298149683664766995630708867/633825300114114700748351602688)⟩
def bound188_k000 : RationalInterval := ⟨(-327513197891916950119623005913703/1267650600228229401496703205376),(-327444930003470304077007491555893/1267650600228229401496703205376)⟩
def bound188_k001 : RationalInterval := ⟨(607247456139193905106661741318481/1267650600228229401496703205376),(607364537030014685891556123744121/1267650600228229401496703205376)⟩
def bound188_k011 : RationalInterval := ⟨(-36625528666907008158758648220229/158456325028528675187087900672),(-292920902854127026302627222627163/1267650600228229401496703205376)⟩
def bound188_k111 : RationalInterval := ⟨(-254609435158047640175828699872659/1267650600228229401496703205376),(-127290656084594136664435230824579/633825300114114700748351602688)⟩
def bound189_k000 : RationalInterval := ⟨(-718670834736237884496246998385255/1267650600228229401496703205376),(-718598969313102612704450475582005/1267650600228229401496703205376)⟩
def bound189_k001 : RationalInterval := ⟨(1314134338760450804918216394166609/1267650600228229401496703205376),(1314257961655178928759139713292153/1267650600228229401496703205376)⟩
def bound189_k011 : RationalInterval := ⟨(-107333755294216558228205819202117/158456325028528675187087900672),(-858582212344600151914400352019291/1267650600228229401496703205376)⟩
def bound189_k111 : RationalInterval := ⟨(-105094926512191465757473827093907/1267650600228229401496703205376),(-52532902087803901532790461880451/633825300114114700748351602688)⟩
def bound190_k000 : RationalInterval := ⟨(-1169082269550334070673318694175335/1267650600228229401496703205376),(-1169006494755986663011587456885301/1267650600228229401496703205376)⟩
def bound190_k001 : RationalInterval := ⟨(2126621397122027930214532648161617/1267650600228229401496703205376),(2126752123275616986623599830505337/1267650600228229401496703205376)⟩
def bound190_k011 : RationalInterval := ⟨(-188574606440880645565742650296901/158456325028528675187087900672),(-1508504129326008189111085440148315/1267650600228229401496703205376)⟩
def bound190_k111 : RationalInterval := ⟨(66625607884605213174309292442221/1267650600228229401496703205376),(33327911430103065295873229137789/633825300114114700748351602688)⟩
def bound191_k000 : RationalInterval := ⟨(-1683616431067767493722188203508327/1267650600228229401496703205376),(-1683536440494916320785908495147573/1267650600228229401496703205376)⟩
def bound191_k001 : RationalInterval := ⟨(3052053668108787472568909728731473/1267650600228229401496703205376),(3052192045403603245997511909447545/1267650600228229401496703205376)⟩
def bound191_k011 : RationalInterval := ⟨(-280991715228660676323127688759877/158456325028528675187087900672),(-2247835728446531792365004395619163/1267650600228229401496703205376)⟩
def bound191_k111 : RationalInterval := ⟨(261384540401986459206578930287213/1267650600228229401496703205376),(130707970096220711418513539671933/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state192.MemAt ξ (coverFlow (12/1) y) ∧
    KAMCoreIIJetStep191.output.Mem KAMCoreIIC0.Family.state192.remainderFrame (SourceJet3.actual (12/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable191.weight_k000 KAMCoreIIJetStep191.context.step.inverse)
      (SourceJet3.actual (12/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound191_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable191.weight_k001 KAMCoreIIJetStep191.context.step.inverse)
      (SourceJet3.actual (12/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound191_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable191.weight_k011 KAMCoreIIJetStep191.context.step.inverse)
      (SourceJet3.actual (12/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound191_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable191.weight_k111 KAMCoreIIJetStep191.context.step.inverse)
      (SourceJet3.actual (12/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound191_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace183.actual_bounds hy
  have ht184 : (KAMCoreIIJetStep184.context.step.position.time : ℝ)+(23/2)=(185/16) := by
    change (((1/16) : ℚ) : ℝ)+(23/2)=(185/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable184.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht184] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace183.bound183_k000.add KAMCoreIICubicObservable184.increment_k000 = bound184_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable184.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht184] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace183.bound183_k001.add KAMCoreIICubicObservable184.increment_k001 = bound184_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable184.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht184] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace183.bound183_k011.add KAMCoreIICubicObservable184.increment_k011 = bound184_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable184.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht184] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace183.bound183_k111.add KAMCoreIICubicObservable184.increment_k111 = bound184_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep184.certificate.sound KAMCoreIIJetStep184.context_accepted KAMCoreIIJetStep184.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep184.certificate.context = KAMCoreIIJetStep184.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht184] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht185 : (KAMCoreIIJetStep185.context.step.position.time : ℝ)+(185/16)=(93/8) := by
    change (((1/16) : ℚ) : ℝ)+(185/16)=(93/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable185.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht185] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound184_k000.add KAMCoreIICubicObservable185.increment_k000 = bound185_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable185.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht185] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound184_k001.add KAMCoreIICubicObservable185.increment_k001 = bound185_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable185.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht185] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound184_k011.add KAMCoreIICubicObservable185.increment_k011 = bound185_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable185.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht185] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound184_k111.add KAMCoreIICubicObservable185.increment_k111 = bound185_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep185.certificate.sound KAMCoreIIJetStep185.context_accepted KAMCoreIIJetStep185.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep185.certificate.context = KAMCoreIIJetStep185.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht185] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht186 : (KAMCoreIIJetStep186.context.step.position.time : ℝ)+(93/8)=(187/16) := by
    change (((1/16) : ℚ) : ℝ)+(93/8)=(187/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable186.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht186] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound185_k000.add KAMCoreIICubicObservable186.increment_k000 = bound186_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable186.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht186] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound185_k001.add KAMCoreIICubicObservable186.increment_k001 = bound186_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable186.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht186] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound185_k011.add KAMCoreIICubicObservable186.increment_k011 = bound186_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable186.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht186] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound185_k111.add KAMCoreIICubicObservable186.increment_k111 = bound186_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep186.certificate.sound KAMCoreIIJetStep186.context_accepted KAMCoreIIJetStep186.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep186.certificate.context = KAMCoreIIJetStep186.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht186] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht187 : (KAMCoreIIJetStep187.context.step.position.time : ℝ)+(187/16)=(47/4) := by
    change (((1/16) : ℚ) : ℝ)+(187/16)=(47/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable187.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht187] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound186_k000.add KAMCoreIICubicObservable187.increment_k000 = bound187_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable187.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht187] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound186_k001.add KAMCoreIICubicObservable187.increment_k001 = bound187_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable187.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht187] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound186_k011.add KAMCoreIICubicObservable187.increment_k011 = bound187_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable187.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht187] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound186_k111.add KAMCoreIICubicObservable187.increment_k111 = bound187_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep187.certificate.sound KAMCoreIIJetStep187.context_accepted KAMCoreIIJetStep187.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep187.certificate.context = KAMCoreIIJetStep187.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht187] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht188 : (KAMCoreIIJetStep188.context.step.position.time : ℝ)+(47/4)=(189/16) := by
    change (((1/16) : ℚ) : ℝ)+(47/4)=(189/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable188.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht188] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound187_k000.add KAMCoreIICubicObservable188.increment_k000 = bound188_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable188.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht188] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound187_k001.add KAMCoreIICubicObservable188.increment_k001 = bound188_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable188.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht188] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound187_k011.add KAMCoreIICubicObservable188.increment_k011 = bound188_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable188.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht188] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound187_k111.add KAMCoreIICubicObservable188.increment_k111 = bound188_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep188.certificate.sound KAMCoreIIJetStep188.context_accepted KAMCoreIIJetStep188.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep188.certificate.context = KAMCoreIIJetStep188.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht188] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht189 : (KAMCoreIIJetStep189.context.step.position.time : ℝ)+(189/16)=(95/8) := by
    change (((1/16) : ℚ) : ℝ)+(189/16)=(95/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable189.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht189] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound188_k000.add KAMCoreIICubicObservable189.increment_k000 = bound189_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable189.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht189] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound188_k001.add KAMCoreIICubicObservable189.increment_k001 = bound189_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable189.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht189] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound188_k011.add KAMCoreIICubicObservable189.increment_k011 = bound189_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable189.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht189] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound188_k111.add KAMCoreIICubicObservable189.increment_k111 = bound189_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep189.certificate.sound KAMCoreIIJetStep189.context_accepted KAMCoreIIJetStep189.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep189.certificate.context = KAMCoreIIJetStep189.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht189] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht190 : (KAMCoreIIJetStep190.context.step.position.time : ℝ)+(95/8)=(191/16) := by
    change (((1/16) : ℚ) : ℝ)+(95/8)=(191/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable190.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht190] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound189_k000.add KAMCoreIICubicObservable190.increment_k000 = bound190_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable190.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht190] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound189_k001.add KAMCoreIICubicObservable190.increment_k001 = bound190_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable190.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht190] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound189_k011.add KAMCoreIICubicObservable190.increment_k011 = bound190_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable190.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht190] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound189_k111.add KAMCoreIICubicObservable190.increment_k111 = bound190_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep190.certificate.sound KAMCoreIIJetStep190.context_accepted KAMCoreIIJetStep190.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep190.certificate.context = KAMCoreIIJetStep190.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht190] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht191 : (KAMCoreIIJetStep191.context.step.position.time : ℝ)+(191/16)=(12/1) := by
    change (((1/16) : ℚ) : ℝ)+(191/16)=(12/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable191.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht191] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound190_k000.add KAMCoreIICubicObservable191.increment_k000 = bound191_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable191.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht191] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound190_k001.add KAMCoreIICubicObservable191.increment_k001 = bound191_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable191.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht191] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound190_k011.add KAMCoreIICubicObservable191.increment_k011 = bound191_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable191.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht191] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound190_k111.add KAMCoreIICubicObservable191.increment_k111 = bound191_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep191.certificate.sound KAMCoreIIJetStep191.context_accepted KAMCoreIIJetStep191.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep191.certificate.context = KAMCoreIIJetStep191.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht191] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace191
