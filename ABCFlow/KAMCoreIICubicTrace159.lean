/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace151
import ABCFlow.KAMCoreIICubicObservable152
import ABCFlow.KAMCoreIICubicObservable153
import ABCFlow.KAMCoreIICubicObservable154
import ABCFlow.KAMCoreIICubicObservable155
import ABCFlow.KAMCoreIICubicObservable156
import ABCFlow.KAMCoreIICubicObservable157
import ABCFlow.KAMCoreIICubicObservable158
import ABCFlow.KAMCoreIICubicObservable159
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace159
open FramedCubicObservable
def bound152_k000 : RationalInterval := ⟨(-1089512610980782636540954989118055/1267650600228229401496703205376),(-1089485728197790665189583212110389/1267650600228229401496703205376)⟩
def bound152_k001 : RationalInterval := ⟨(1640824519418848082823367395266897/1267650600228229401496703205376),(1640870860285523574029727648323449/1267650600228229401496703205376)⟩
def bound152_k011 : RationalInterval := ⟨(-114460359722455146649584684829253/158456325028528675187087900672),(-915646856857240329565745375585115/1267650600228229401496703205376)⟩
def bound152_k111 : RationalInterval := ⟨(-268999077946594151796704977780115/1267650600228229401496703205376),(-134491129912224517974657172035715/633825300114114700748351602688)⟩
def bound153_k000 : RationalInterval := ⟨(-788909838110887001525818318209639/1267650600228229401496703205376),(-788882295653209209931490016485941/1267650600228229401496703205376)⟩
def bound153_k001 : RationalInterval := ⟨(1201506217301891508066024219103569/1267650600228229401496703205376),(1201553563652742520581868124510073/1267650600228229401496703205376)⟩
def bound153_k011 : RationalInterval := ⟨(-81411544314916384514595983002181/158456325028528675187087900672),(-651255597372662972338847398994779/1267650600228229401496703205376)⟩
def bound153_k111 : RationalInterval := ⟨(-260821191620754361901877258255763/1267650600228229401496703205376),(-130402079965546539801403795495043/633825300114114700748351602688)⟩
def bound154_k000 : RationalInterval := ⟨(-514932739884769304729021616308839/1267650600228229401496703205376),(-514904540430425598850576227885621/1267650600228229401496703205376)⟩
def bound154_k001 : RationalInterval := ⟨(793508895421355290911283336073553/1267650600228229401496703205376),(793557199828416999580816259028857/1267650600228229401496703205376)⟩
def bound154_k011 : RationalInterval := ⟨(-49459368286066663798664032750149/158456325028528675187087900672),(-395637469426146079113806283252571/1267650600228229401496703205376)⟩
def bound154_k111 : RationalInterval := ⟨(-265333640353201594199218162924947/1267650600228229401496703205376),(-132658194702632928235160779151491/633825300114114700748351602688)⟩
def bound155_k000 : RationalInterval := ⟨(-266870875640096296454457453265511/1267650600228229401496703205376),(-266842024093716213981827416580661/1267650600228229401496703205376)⟩
def bound155_k001 : RationalInterval := ⟨(417477821165018165510318368903505/1267650600228229401496703205376),(417527044035717488144925938292601/1267650600228229401496703205376)⟩
def bound155_k011 : RationalInterval := ⟨(-18947242998856672273145649236549/158456325028528675187087900672),(-151539769260631437220411426710363/1267650600228229401496703205376)⟩
def bound155_k111 : RationalInterval := ⟨(-279709496502541800554054743391635/1267650600228229401496703205376),(-139846011241322986494547733043331/633825300114114700748351602688)⟩
def bound156_k000 : RationalInterval := ⟨(-43408137620035772303603039289959/1267650600228229401496703205376),(-43378633861238167254769034191413/1267650600228229401496703205376)⟩
def bound156_k001 : RationalInterval := ⟨(72886559697656740009157768401233/1267650600228229401496703205376),(72936694940069432573712034043769/1267650600228229401496703205376)⟩
def bound156_k011 : RationalInterval := ⟨(9917927100627366279694615508411/158456325028528675187087900672),(79382266859109040069313858395301/1267650600228229401496703205376)⟩
def bound156_k111 : RationalInterval := ⟨(-301553325212692156446832556146067/1267650600228229401496703205376),(-150767812742136542274812085852291/633825300114114700748351602688)⟩
def bound157_k000 : RationalInterval := ⟨(157135445486662893478036523105689/1267650600228229401496703205376),(157165599161265301455262961507787/1267650600228229401496703205376)⟩
def bound157_k001 : RationalInterval := ⟨(-241583845507428224447831794888367/1267650600228229401496703205376),(-241532807443042065410708276111495/1267650600228229401496703205376)⟩
def bound157_k011 : RationalInterval := ⟨(37034290351483122412189047780795/158456325028528675187087900672),(296313820054762727661618845473957/1267650600228229401496703205376)⟩
def bound157_k111 : RationalInterval := ⟨(-328886598965704961144453797412243/1267650600228229401496703205376),(-164434337099365547924779058911363/633825300114114700748351602688)⟩
def bound158_k000 : RationalInterval := ⟨(336619353874263888474781713612185/1267650600228229401496703205376),(336650153200788064169264815414731/1267650600228229401496703205376)⟩
def bound158_k001 : RationalInterval := ⟨(-527740305466234246716272289885871/1267650600228229401496703205376),(-527688372282293009518424478836871/1267650600228229401496703205376)⟩
def bound158_k011 : RationalInterval := ⟨(62377019065650977205440203126203/158456325028528675187087900672),(499056269484287936028784652737701/1267650600228229401496703205376)⟩
def bound158_k111 : RationalInterval := ⟨(-360108787253362707274597690932627/1267650600228229401496703205376),(-180045319451073840618582600636547/633825300114114700748351602688)⟩
def bound159_k000 : RationalInterval := ⟨(496948275424393699216185507888537/1267650600228229401496703205376),(496979714647789838866881154522571/1267650600228229401496703205376)⟩
def bound159_k001 : RationalInterval := ⟨(-787643587229875930594639963074223/1267650600228229401496703205376),(-787590758852296338114545693616263/1267650600228229401496703205376)⟩
def bound159_k011 : RationalInterval := ⟨(85974677720369499196133848315323/158456325028528675187087900672),(687838139538131837596471249624229/1267650600228229401496703205376)⟩
def bound159_k111 : RationalInterval := ⟨(-393946733345548295641541800525203/1267650600228229401496703205376),(-196964180356638940346120128485507/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state160.MemAt ξ (coverFlow (10/1) y) ∧
    KAMCoreIIJetStep159.output.Mem KAMCoreIIC0.Family.state160.remainderFrame (SourceJet3.actual (10/1) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable159.weight_k000 KAMCoreIIJetStep159.context.step.inverse)
      (SourceJet3.actual (10/1) y ![1,-1,0] ![1,0,1]).k000 ∈ bound159_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable159.weight_k001 KAMCoreIIJetStep159.context.step.inverse)
      (SourceJet3.actual (10/1) y ![1,-1,0] ![1,0,1]).k001 ∈ bound159_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable159.weight_k011 KAMCoreIIJetStep159.context.step.inverse)
      (SourceJet3.actual (10/1) y ![1,-1,0] ![1,0,1]).k011 ∈ bound159_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable159.weight_k111 KAMCoreIIJetStep159.context.step.inverse)
      (SourceJet3.actual (10/1) y ![1,-1,0] ![1,0,1]).k111 ∈ bound159_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace151.actual_bounds hy
  have ht152 : (KAMCoreIIJetStep152.context.step.position.time : ℝ)+(19/2)=(153/16) := by
    change (((1/16) : ℚ) : ℝ)+(19/2)=(153/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable152.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht152] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace151.bound151_k000.add KAMCoreIICubicObservable152.increment_k000 = bound152_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable152.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht152] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace151.bound151_k001.add KAMCoreIICubicObservable152.increment_k001 = bound152_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable152.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht152] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace151.bound151_k011.add KAMCoreIICubicObservable152.increment_k011 = bound152_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable152.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht152] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace151.bound151_k111.add KAMCoreIICubicObservable152.increment_k111 = bound152_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep152.certificate.sound KAMCoreIIJetStep152.context_accepted KAMCoreIIJetStep152.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep152.certificate.context = KAMCoreIIJetStep152.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht152] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht153 : (KAMCoreIIJetStep153.context.step.position.time : ℝ)+(153/16)=(77/8) := by
    change (((1/16) : ℚ) : ℝ)+(153/16)=(77/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable153.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht153] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound152_k000.add KAMCoreIICubicObservable153.increment_k000 = bound153_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable153.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht153] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound152_k001.add KAMCoreIICubicObservable153.increment_k001 = bound153_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable153.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht153] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound152_k011.add KAMCoreIICubicObservable153.increment_k011 = bound153_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable153.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht153] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound152_k111.add KAMCoreIICubicObservable153.increment_k111 = bound153_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep153.certificate.sound KAMCoreIIJetStep153.context_accepted KAMCoreIIJetStep153.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep153.certificate.context = KAMCoreIIJetStep153.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht153] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht154 : (KAMCoreIIJetStep154.context.step.position.time : ℝ)+(77/8)=(155/16) := by
    change (((1/16) : ℚ) : ℝ)+(77/8)=(155/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable154.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht154] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound153_k000.add KAMCoreIICubicObservable154.increment_k000 = bound154_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable154.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht154] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound153_k001.add KAMCoreIICubicObservable154.increment_k001 = bound154_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable154.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht154] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound153_k011.add KAMCoreIICubicObservable154.increment_k011 = bound154_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable154.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht154] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound153_k111.add KAMCoreIICubicObservable154.increment_k111 = bound154_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep154.certificate.sound KAMCoreIIJetStep154.context_accepted KAMCoreIIJetStep154.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep154.certificate.context = KAMCoreIIJetStep154.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht154] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht155 : (KAMCoreIIJetStep155.context.step.position.time : ℝ)+(155/16)=(39/4) := by
    change (((1/16) : ℚ) : ℝ)+(155/16)=(39/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable155.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht155] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound154_k000.add KAMCoreIICubicObservable155.increment_k000 = bound155_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable155.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht155] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound154_k001.add KAMCoreIICubicObservable155.increment_k001 = bound155_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable155.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht155] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound154_k011.add KAMCoreIICubicObservable155.increment_k011 = bound155_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable155.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht155] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound154_k111.add KAMCoreIICubicObservable155.increment_k111 = bound155_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep155.certificate.sound KAMCoreIIJetStep155.context_accepted KAMCoreIIJetStep155.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep155.certificate.context = KAMCoreIIJetStep155.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht155] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht156 : (KAMCoreIIJetStep156.context.step.position.time : ℝ)+(39/4)=(157/16) := by
    change (((1/16) : ℚ) : ℝ)+(39/4)=(157/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable156.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht156] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound155_k000.add KAMCoreIICubicObservable156.increment_k000 = bound156_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable156.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht156] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound155_k001.add KAMCoreIICubicObservable156.increment_k001 = bound156_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable156.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht156] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound155_k011.add KAMCoreIICubicObservable156.increment_k011 = bound156_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable156.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht156] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound155_k111.add KAMCoreIICubicObservable156.increment_k111 = bound156_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep156.certificate.sound KAMCoreIIJetStep156.context_accepted KAMCoreIIJetStep156.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep156.certificate.context = KAMCoreIIJetStep156.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht156] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht157 : (KAMCoreIIJetStep157.context.step.position.time : ℝ)+(157/16)=(79/8) := by
    change (((1/16) : ℚ) : ℝ)+(157/16)=(79/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable157.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht157] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound156_k000.add KAMCoreIICubicObservable157.increment_k000 = bound157_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable157.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht157] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound156_k001.add KAMCoreIICubicObservable157.increment_k001 = bound157_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable157.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht157] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound156_k011.add KAMCoreIICubicObservable157.increment_k011 = bound157_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable157.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht157] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound156_k111.add KAMCoreIICubicObservable157.increment_k111 = bound157_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep157.certificate.sound KAMCoreIIJetStep157.context_accepted KAMCoreIIJetStep157.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep157.certificate.context = KAMCoreIIJetStep157.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht157] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht158 : (KAMCoreIIJetStep158.context.step.position.time : ℝ)+(79/8)=(159/16) := by
    change (((1/16) : ℚ) : ℝ)+(79/8)=(159/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable158.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht158] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound157_k000.add KAMCoreIICubicObservable158.increment_k000 = bound158_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable158.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht158] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound157_k001.add KAMCoreIICubicObservable158.increment_k001 = bound158_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable158.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht158] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound157_k011.add KAMCoreIICubicObservable158.increment_k011 = bound158_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable158.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht158] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound157_k111.add KAMCoreIICubicObservable158.increment_k111 = bound158_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep158.certificate.sound KAMCoreIIJetStep158.context_accepted KAMCoreIIJetStep158.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep158.certificate.context = KAMCoreIIJetStep158.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht158] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht159 : (KAMCoreIIJetStep159.context.step.position.time : ℝ)+(159/16)=(10/1) := by
    change (((1/16) : ℚ) : ℝ)+(159/16)=(10/1)
    norm_num
  have deltak000 := KAMCoreIICubicObservable159.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht159] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound158_k000.add KAMCoreIICubicObservable159.increment_k000 = bound159_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable159.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht159] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound158_k001.add KAMCoreIICubicObservable159.increment_k001 = bound159_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable159.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht159] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound158_k011.add KAMCoreIICubicObservable159.increment_k011 = bound159_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable159.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht159] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound158_k111.add KAMCoreIICubicObservable159.increment_k111 = bound159_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep159.certificate.sound KAMCoreIIJetStep159.context_accepted KAMCoreIIJetStep159.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep159.certificate.context = KAMCoreIIJetStep159.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht159] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace159
