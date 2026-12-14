/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIICubicTrace95
import ABCFlow.KAMCoreIICubicObservable96
import ABCFlow.KAMCoreIICubicObservable97
import ABCFlow.KAMCoreIICubicObservable98
import ABCFlow.KAMCoreIICubicObservable99
import ABCFlow.KAMCoreIICubicObservable100
import ABCFlow.KAMCoreIICubicObservable101
import ABCFlow.KAMCoreIICubicObservable102
import ABCFlow.KAMCoreIICubicObservable103
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicTrace103
open FramedCubicObservable
def bound96_k000 : RationalInterval := ⟨(19819365573615842008290959211929/1267650600228229401496703205376),(19820461441586783187424789011915/1267650600228229401496703205376)⟩
def bound96_k001 : RationalInterval := ⟨(-1038159528643707464271030270144175/1267650600228229401496703205376),(-1038155225024920682080977504561287/1267650600228229401496703205376)⟩
def bound96_k011 : RationalInterval := ⟨(206703751915108942509884423468475/158456325028528675187087900672),(1653635248072730144465455631326373/1267650600228229401496703205376)⟩
def bound96_k111 : RationalInterval := ⟨(-1080124422779627560023208821161363/1267650600228229401496703205376),(-540060938959342839379447817492611/633825300114114700748351602688)⟩
def bound97_k000 : RationalInterval := ⟨(-8635969855472431832584798159463/1267650600228229401496703205376),(-8634856484947094827695110742581/1267650600228229401496703205376)⟩
def bound97_k001 : RationalInterval := ⟨(-919370283067592906772803652267695/1267650600228229401496703205376),(-919365913107113287805428909336711/1267650600228229401496703205376)⟩
def bound97_k011 : RationalInterval := ⟨(185882446244542138826045929485755/158456325028528675187087900672),(1487064892097097258904670735195301/1267650600228229401496703205376)⟩
def bound97_k111 : RationalInterval := ⟨(-978292064998092707341110071950739/1267650600228229401496703205376),(-489144737360571200540691633854595/633825300114114700748351602688)⟩
def bound98_k000 : RationalInterval := ⟨(-30138141604315875650318380647015/1267650600228229401496703205376),(-30137009805133497500149292589621/1267650600228229401496703205376)⟩
def bound98_k001 : RationalInterval := ⟨(-825335679580297427478389029973679/1267650600228229401496703205376),(-825331246857344418512547396053127/1267650600228229401496703205376)⟩
def bound98_k011 : RationalInterval := ⟨(169344516566765896728519316796859/158456325028528675187087900672),(1354761540795703734017757169081509/1267650600228229401496703205376)⟩
def bound98_k111 : RationalInterval := ⟨(-897362723720619278733660025421203/1267650600228229401496703205376),(-448680044567022187775955600464003/633825300114114700748351602688)⟩
def bound99_k000 : RationalInterval := ⟨(-45498063265535292509659308835431/1267650600228229401496703205376),(-45496912088497904314402918490677/1267650600228229401496703205376)⟩
def bound99_k001 : RationalInterval := ⟨(-753567742973334424126507094748847/1267650600228229401496703205376),(-753563250789991659428173600647303/1267650600228229401496703205376)⟩
def bound99_k011 : RationalInterval := ⟨(156665765300808476157423037117883/158456325028528675187087900672),(1253331613826268719165852610485413/1267650600228229401496703205376)⟩
def bound99_k111 : RationalInterval := ⟨(-835245870740711447990386352356755/1267650600228229401496703205376),(-417621596438011950264666927978627/633825300114114700748351602688)⟩
def bound100_k000 : RationalInterval := ⟨(-55492350384940020365881895109223/1267650600228229401496703205376),(-55491178739449595293223553458741/1267650600228229401496703205376)⟩
def bound100_k001 : RationalInterval := ⟨(-701702128386694152992956435246767/1267650600228229401496703205376),(-701697579792659220254621240256647/1267650600228229401496703205376)⟩
def bound100_k011 : RationalInterval := ⟨(147449432108419602562909393843643/158456325028528675187087900672),(1179601028680843485697558087490725/1267650600228229401496703205376)⟩
def bound100_k111 : RationalInterval := ⟨(-790028881206641919222885731171731/1267650600228229401496703205376),(-395013080492860034204586809284739/633825300114114700748351602688)⟩
def bound101_k000 : RationalInterval := ⟨(-60861494197679040475584760463975/1267650600228229401496703205376),(-60860300957218282217183500952117/1267650600228229401496703205376)⟩
def bound101_k001 : RationalInterval := ⟨(-667518327210506679945049829912239/1267650600228229401496703205376),(-667513725112928799108107926366343/1267650600228229401496703205376)⟩
def bound101_k011 : RationalInterval := ⟨(141329354061890247591336501507515/158456325028528675187087900672),(1130640482165008164556794123803813/1267650600228229401496703205376)⟩
def bound101_k111 : RationalInterval := ⟨(-759987738883038095821541917752723/1267650600228229401496703205376),(-379992488548026417869268629903491/633825300114114700748351602688)⟩
def bound102_k000 : RationalInterval := ⟨(-62312562547260570258971221639783/1267650600228229401496703205376),(-62311346545189361224663196099125/1267650600228229401496703205376)⟩
def bound102_k001 : RationalInterval := ⟨(-648945483913290151008714351292079/1267650600228229401496703205376),(-648940831085146148994434307844231/1267650600228229401496703205376)⟩
def bound102_k011 : RationalInterval := ⟨(137971004718146259498065761859003/158456325028528675187087900672),(1103773762966084314124137630031013/1267650600228229401496703205376)⟩
def bound102_k111 : RationalInterval := ⟨(-743589536618021696195122904858003/1267650600228229401496703205376),(-371793366957533131979735039268995/633825300114114700748351602688)⟩
def bound103_k000 : RationalInterval := ⟨(-60525264157561800399924244071015/1267650600228229401496703205376),(-60524024191338047346088389501493/1267650600228229401496703205376)⟩
def bound103_k001 : RationalInterval := ⟨(-644057614338406180338580230876847/1267650600228229401496703205376),(-644052910000171240237134601644167/1267650600228229401496703205376)⟩
def bound103_k011 : RationalInterval := ⟨(137071007693950586742893041087931/158456325028528675187087900672),(1096573860229223568103761908882597/1267650600228229401496703205376)⟩
def bound103_k111 : RationalInterval := ⟨(-739489357692099847966948512923027/1267650600228229401496703205376),(-369743257293271836192735259580547/633825300114114700748351602688)⟩
theorem actual_bounds {ξ : Fin 2 → ℝ} {y : Space}
    (hy : KAMCoreIIC0.Family.state0.MemAt ξ y) :
    KAMCoreIIC0.Family.state104.MemAt ξ (coverFlow (13/2) y) ∧
    KAMCoreIIJetStep103.output.Mem KAMCoreIIC0.Family.state104.remainderFrame (SourceJet3.actual (13/2) y ![1,-1,0] ![1,0,1]) ∧
    rationalRow (weightedRow KAMCoreIICubicObservable103.weight_k000 KAMCoreIIJetStep103.context.step.inverse)
      (SourceJet3.actual (13/2) y ![1,-1,0] ![1,0,1]).k000 ∈ bound103_k000 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable103.weight_k001 KAMCoreIIJetStep103.context.step.inverse)
      (SourceJet3.actual (13/2) y ![1,-1,0] ![1,0,1]).k001 ∈ bound103_k001 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable103.weight_k011 KAMCoreIIJetStep103.context.step.inverse)
      (SourceJet3.actual (13/2) y ![1,-1,0] ![1,0,1]).k011 ∈ bound103_k011 ∧
    rationalRow (weightedRow KAMCoreIICubicObservable103.weight_k111 KAMCoreIIJetStep103.context.step.inverse)
      (SourceJet3.actual (13/2) y ![1,-1,0] ![1,0,1]).k111 ∈ bound103_k111 := by
  obtain ⟨hpos,hjets,h000,h001,h011,h111⟩ := KAMCoreIICubicTrace95.actual_bounds hy
  have ht96 : (KAMCoreIIJetStep96.context.step.position.time : ℝ)+(6/1)=(97/16) := by
    change (((1/16) : ℚ) : ℝ)+(6/1)=(97/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable96.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht96] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : KAMCoreIICubicTrace95.bound95_k000.add KAMCoreIICubicObservable96.increment_k000 = bound96_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable96.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht96] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : KAMCoreIICubicTrace95.bound95_k001.add KAMCoreIICubicObservable96.increment_k001 = bound96_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable96.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht96] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : KAMCoreIICubicTrace95.bound95_k011.add KAMCoreIICubicObservable96.increment_k011 = bound96_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable96.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht96] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : KAMCoreIICubicTrace95.bound95_k111.add KAMCoreIICubicObservable96.increment_k111 = bound96_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep96.certificate.sound KAMCoreIIJetStep96.context_accepted KAMCoreIIJetStep96.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep96.certificate.context = KAMCoreIIJetStep96.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht96] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht97 : (KAMCoreIIJetStep97.context.step.position.time : ℝ)+(97/16)=(49/8) := by
    change (((1/16) : ℚ) : ℝ)+(97/16)=(49/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable97.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht97] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound96_k000.add KAMCoreIICubicObservable97.increment_k000 = bound97_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable97.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht97] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound96_k001.add KAMCoreIICubicObservable97.increment_k001 = bound97_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable97.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht97] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound96_k011.add KAMCoreIICubicObservable97.increment_k011 = bound97_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable97.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht97] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound96_k111.add KAMCoreIICubicObservable97.increment_k111 = bound97_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep97.certificate.sound KAMCoreIIJetStep97.context_accepted KAMCoreIIJetStep97.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep97.certificate.context = KAMCoreIIJetStep97.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht97] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht98 : (KAMCoreIIJetStep98.context.step.position.time : ℝ)+(49/8)=(99/16) := by
    change (((1/16) : ℚ) : ℝ)+(49/8)=(99/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable98.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht98] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound97_k000.add KAMCoreIICubicObservable98.increment_k000 = bound98_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable98.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht98] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound97_k001.add KAMCoreIICubicObservable98.increment_k001 = bound98_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable98.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht98] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound97_k011.add KAMCoreIICubicObservable98.increment_k011 = bound98_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable98.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht98] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound97_k111.add KAMCoreIICubicObservable98.increment_k111 = bound98_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep98.certificate.sound KAMCoreIIJetStep98.context_accepted KAMCoreIIJetStep98.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep98.certificate.context = KAMCoreIIJetStep98.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht98] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht99 : (KAMCoreIIJetStep99.context.step.position.time : ℝ)+(99/16)=(25/4) := by
    change (((1/16) : ℚ) : ℝ)+(99/16)=(25/4)
    norm_num
  have deltak000 := KAMCoreIICubicObservable99.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht99] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound98_k000.add KAMCoreIICubicObservable99.increment_k000 = bound99_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable99.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht99] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound98_k001.add KAMCoreIICubicObservable99.increment_k001 = bound99_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable99.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht99] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound98_k011.add KAMCoreIICubicObservable99.increment_k011 = bound99_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable99.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht99] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound98_k111.add KAMCoreIICubicObservable99.increment_k111 = bound99_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep99.certificate.sound KAMCoreIIJetStep99.context_accepted KAMCoreIIJetStep99.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep99.certificate.context = KAMCoreIIJetStep99.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht99] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht100 : (KAMCoreIIJetStep100.context.step.position.time : ℝ)+(25/4)=(101/16) := by
    change (((1/16) : ℚ) : ℝ)+(25/4)=(101/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable100.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht100] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound99_k000.add KAMCoreIICubicObservable100.increment_k000 = bound100_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable100.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht100] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound99_k001.add KAMCoreIICubicObservable100.increment_k001 = bound100_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable100.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht100] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound99_k011.add KAMCoreIICubicObservable100.increment_k011 = bound100_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable100.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht100] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound99_k111.add KAMCoreIICubicObservable100.increment_k111 = bound100_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep100.certificate.sound KAMCoreIIJetStep100.context_accepted KAMCoreIIJetStep100.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep100.certificate.context = KAMCoreIIJetStep100.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht100] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht101 : (KAMCoreIIJetStep101.context.step.position.time : ℝ)+(101/16)=(51/8) := by
    change (((1/16) : ℚ) : ℝ)+(101/16)=(51/8)
    norm_num
  have deltak000 := KAMCoreIICubicObservable101.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht101] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound100_k000.add KAMCoreIICubicObservable101.increment_k000 = bound101_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable101.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht101] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound100_k001.add KAMCoreIICubicObservable101.increment_k001 = bound101_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable101.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht101] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound100_k011.add KAMCoreIICubicObservable101.increment_k011 = bound101_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable101.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht101] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound100_k111.add KAMCoreIICubicObservable101.increment_k111 = bound101_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep101.certificate.sound KAMCoreIIJetStep101.context_accepted KAMCoreIIJetStep101.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep101.certificate.context = KAMCoreIIJetStep101.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht101] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht102 : (KAMCoreIIJetStep102.context.step.position.time : ℝ)+(51/8)=(103/16) := by
    change (((1/16) : ℚ) : ℝ)+(51/8)=(103/16)
    norm_num
  have deltak000 := KAMCoreIICubicObservable102.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht102] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound101_k000.add KAMCoreIICubicObservable102.increment_k000 = bound102_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable102.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht102] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound101_k001.add KAMCoreIICubicObservable102.increment_k001 = bound102_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable102.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht102] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound101_k011.add KAMCoreIICubicObservable102.increment_k011 = bound102_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable102.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht102] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound101_k111.add KAMCoreIICubicObservable102.increment_k111 = bound102_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep102.certificate.sound KAMCoreIIJetStep102.context_accepted KAMCoreIIJetStep102.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep102.certificate.context = KAMCoreIIJetStep102.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht102] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  have ht103 : (KAMCoreIIJetStep103.context.step.position.time : ℝ)+(103/16)=(13/2) := by
    change (((1/16) : ℚ) : ℝ)+(103/16)=(13/2)
    norm_num
  have deltak000 := KAMCoreIICubicObservable103.sound_k000 hpos hjets
  rw [SourceJet3.advance_actual, ht103] at deltak000
  have nextk000 := increment_mem h000 deltak000
  have hgk000 : bound102_k000.add KAMCoreIICubicObservable103.increment_k000 = bound103_k000 := by decide +kernel
  rw [hgk000] at nextk000
  have deltak001 := KAMCoreIICubicObservable103.sound_k001 hpos hjets
  rw [SourceJet3.advance_actual, ht103] at deltak001
  have nextk001 := increment_mem h001 deltak001
  have hgk001 : bound102_k001.add KAMCoreIICubicObservable103.increment_k001 = bound103_k001 := by decide +kernel
  rw [hgk001] at nextk001
  have deltak011 := KAMCoreIICubicObservable103.sound_k011 hpos hjets
  rw [SourceJet3.advance_actual, ht103] at deltak011
  have nextk011 := increment_mem h011 deltak011
  have hgk011 : bound102_k011.add KAMCoreIICubicObservable103.increment_k011 = bound103_k011 := by decide +kernel
  rw [hgk011] at nextk011
  have deltak111 := KAMCoreIICubicObservable103.sound_k111 hpos hjets
  rw [SourceJet3.advance_actual, ht103] at deltak111
  have nextk111 := increment_mem h111 deltak111
  have hgk111 : bound102_k111.add KAMCoreIICubicObservable103.increment_k111 = bound103_k111 := by decide +kernel
  rw [hgk111] at nextk111
  have next := KAMCoreIIJetStep103.certificate.sound KAMCoreIIJetStep103.context_accepted KAMCoreIIJetStep103.certificate_valid hpos hjets
  have hctx : KAMCoreIIJetStep103.certificate.context = KAMCoreIIJetStep103.context := rfl
  rw [hctx,← Flow.map_add,SourceJet3.advance_actual,ht103] at next
  have hpos := next.1
  have hjets := next.2
  have h000 := nextk000
  have h001 := nextk001
  have h011 := nextk011
  have h111 := nextk111
  exact ⟨hpos,hjets,h000,h001,h011,h111⟩
end ABCFlow.KAMCoreIICubicTrace103
