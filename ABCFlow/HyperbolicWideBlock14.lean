/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock13
import ABCFlow.HyperbolicHalf.Step56
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state54 : Doubleton 2 := {HyperbolicHalf.state54 with
  parameters := wideParameters
  remainderBox := ![⟨(-15975217855199 : ℚ) / 1152921504606846976, (15975217855199 : ℚ) / 1152921504606846976⟩, ⟨(-581781636953 : ℚ) / 576460752303423488, (581781636953 : ℚ) / 576460752303423488⟩, ⟨(-327710682269 : ℚ) / 576460752303423488, (327710682269 : ℚ) / 576460752303423488⟩]}
def step53 : DoubletonEndpoint 2 := {HyperbolicHalf.step53 with
  input := state53
  output := state54}
theorem step53_valid : step53.Valid := by
  refine ⟨HyperbolicHalf.step53_accepted.2.1.1,?_,
    HyperbolicHalf.step53_accepted.2.1.2.2.1,
    HyperbolicHalf.step53_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step53_accepted : step53.Accepted :=
  ⟨HyperbolicHalf.step53_accepted.1,step53_valid,HyperbolicHalf.step53_accepted.2.2⟩
def tangent53 : DoubletonTangent 2 where
  step := step53
  inputBox := ![⟨(2896882628550801727 : ℚ) / 1152921504606846976, (3084949944932137485 : ℚ) / 1152921504606846976⟩, ⟨(911046100602924129 : ℚ) / 1152921504606846976, (925101905178591373 : ℚ) / 1152921504606846976⟩, ⟨(-70225216302627525 : ℚ) / 1152921504606846976, (-62574414915943113 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3101073378913321569 : ℚ) / 1152921504606846976, (3304971080953428245 : ℚ) / 1152921504606846976⟩, ⟨(109695588691054061 : ℚ) / 144115188075855872, (892513046271593619 : ℚ) / 1152921504606846976⟩, ⟨(-68794030420021245 : ℚ) / 1152921504606846976, (-15088220398780681 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer53
  offsetRadius := (364202470495113 : ℚ) / 288230376151711744
  inputRadius := (2355373561088505463 : ℚ) / 576460752303423488
theorem tangent53_valid : tangent53.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer53_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube53 : JetChecker.Box := ![⟨(147317177527219178304587 : ℚ) / 302231454903657293676544, (161360791742081359572041 : ℚ) / 302231454903657293676544⟩, ⟨(1948689648676368994136893 : ℚ) / 604462909807314587353088, (123056214738772668478643 : ℚ) / 37778931862957161709568⟩, ⟨(1678120131730994510516735 : ℚ) / 604462909807314587353088, (1710385025342140224364809 : ℚ) / 604462909807314587353088⟩]
def sin53 : Fin 3 → ScaledInterval := ![⟨8527821690861484177, 9499277015159225724⟩, ⟨-2132179541212345239, -1512374423702667464⟩, ⟨5605834066070821674, 6647619855534928152⟩]
def cos53 : Fin 3 → ScaledInterval := ![⟨15860443566318188646, 16317477417032889697⟩, ⟨-18384494200835737921, -18323357061744271666⟩, ⟨-17562590566956703087, -17222651077953657332⟩]
def winding53 : Fin 3 → ℤ := ![0, 0, 0]
def reflect53 : Fin 3 → Bool := ![false, true, true]
def field53 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin53 i).toRational 18446744073709551616)
  (fun i => (cos53 i).toRational 18446744073709551616)
theorem sin53_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube53 i) (winding53 i) (reflect53 i)).Included
      ((sin53 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube53 i) (winding53 i)
    (reflect53 i) (sin53 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos53_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube53 i) (winding53 i) (reflect53 i)).Included
      ((cos53 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube53 i) (winding53 i)
    (reflect53 i) (cos53 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed53 {ξ : Fin 2 → ℝ} {x : Space} (hx : state53.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step53.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step53 step53_accepted
    tangent53_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube53 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin53_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding53 i) (reflect53 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos53_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding53 i) (reflect53 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field53 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field53).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state55 : Doubleton 2 := {HyperbolicHalf.state55 with
  parameters := wideParameters
  remainderBox := ![⟨(-17297118724049 : ℚ) / 1152921504606846976, (17297118724049 : ℚ) / 1152921504606846976⟩, ⟨(-1243960980803 : ℚ) / 1152921504606846976, (1243960980803 : ℚ) / 1152921504606846976⟩, ⟨(-727383062033 : ℚ) / 1152921504606846976, (727383062033 : ℚ) / 1152921504606846976⟩]}
def step54 : DoubletonEndpoint 2 := {HyperbolicHalf.step54 with
  input := state54
  output := state55}
theorem step54_valid : step54.Valid := by
  refine ⟨HyperbolicHalf.step54_accepted.2.1.1,?_,
    HyperbolicHalf.step54_accepted.2.1.2.2.1,
    HyperbolicHalf.step54_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step54_accepted : step54.Accepted :=
  ⟨HyperbolicHalf.step54_accepted.1,step54_valid,HyperbolicHalf.step54_accepted.2.2⟩
def tangent54 : DoubletonTangent 2 where
  step := step54
  inputBox := ![⟨(3101073378913321569 : ℚ) / 1152921504606846976, (3304971080953428245 : ℚ) / 1152921504606846976⟩, ⟨(109695588691054061 : ℚ) / 144115188075855872, (892513046271593619 : ℚ) / 1152921504606846976⟩, ⟨(-68794030420021245 : ℚ) / 1152921504606846976, (-15088220398780681 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1658796837249469723 : ℚ) / 576460752303423488, (3538381968353198419 : ℚ) / 1152921504606846976⟩, ⟨(844574588692300755 : ℚ) / 1152921504606846976, (860566289119663261 : ℚ) / 1152921504606846976⟩, ⟨(-67649034034162241 : ℚ) / 1152921504606846976, (-58275798314981059 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer54
  offsetRadius := (1556791155078547 : ℚ) / 1152921504606846976
  inputRadius := (5035798879242384475 : ℚ) / 1152921504606846976
theorem tangent54_valid : tangent54.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer54_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube54 : JetChecker.Box := ![⟨(535220960207902644997693 : ℚ) / 1208925819614629174706176, (595589009609016035523429 : ℚ) / 1208925819614629174706176⟩, ⟨(1929416605190165364842321 : ℚ) / 604462909807314587353088, (3903699950182786210261449 : ℚ) / 1208925819614629174706176⟩, ⟨(3414449197648482589221745 : ℚ) / 1208925819614629174706176, (3483184928240144267971281 : ℚ) / 1208925819614629174706176⟩]
def sin54 : Fin 3 → ScaledInterval := ![⟨7801783777940521307, 8825626802940987397⟩, ⟨-1613186572457283475, -926908681470860408⟩, ⟨4705007405532144366, 5798021694552988951⟩]
def cos54 : Fin 3 → ScaledInterval := ![⟨16237269499441448288, 16684005632613960268⟩, ⟨-18423397993910337162, -18376177327366320004⟩, ⟨-17829245919098878116, -17522078128263109557⟩]
def winding54 : Fin 3 → ℤ := ![0, 0, 0]
def reflect54 : Fin 3 → Bool := ![false, true, true]
def field54 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin54 i).toRational 18446744073709551616)
  (fun i => (cos54 i).toRational 18446744073709551616)
theorem sin54_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube54 i) (winding54 i) (reflect54 i)).Included
      ((sin54 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube54 i) (winding54 i)
    (reflect54 i) (sin54 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos54_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube54 i) (winding54 i) (reflect54 i)).Included
      ((cos54 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube54 i) (winding54 i)
    (reflect54 i) (cos54 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed54 {ξ : Fin 2 → ℝ} {x : Space} (hx : state54.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step54.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step54 step54_accepted
    tangent54_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube54 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin54_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding54 i) (reflect54 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos54_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding54 i) (reflect54 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field54 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field54).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state56 : Doubleton 2 := {HyperbolicHalf.state56 with
  parameters := wideParameters
  remainderBox := ![⟨(-18700682705053 : ℚ) / 1152921504606846976, (18700682705053 : ℚ) / 1152921504606846976⟩, ⟨(-334280633435 : ℚ) / 288230376151711744, (334280633435 : ℚ) / 288230376151711744⟩, ⟨(-811740385973 : ℚ) / 1152921504606846976, (811740385973 : ℚ) / 1152921504606846976⟩]}
def step55 : DoubletonEndpoint 2 := {HyperbolicHalf.step55 with
  input := state55
  output := state56}
theorem step55_valid : step55.Valid := by
  refine ⟨HyperbolicHalf.step55_accepted.2.1.1,?_,
    HyperbolicHalf.step55_accepted.2.1.2.2.1,
    HyperbolicHalf.step55_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step55_accepted : step55.Accepted :=
  ⟨HyperbolicHalf.step55_accepted.1,step55_valid,HyperbolicHalf.step55_accepted.2.2⟩
def tangent55 : DoubletonTangent 2 where
  step := step55
  inputBox := ![⟨(1658796837249469723 : ℚ) / 576460752303423488, (3538381968353198419 : ℚ) / 1152921504606846976⟩, ⟨(844574588692300755 : ℚ) / 1152921504606846976, (860566289119663261 : ℚ) / 1152921504606846976⟩, ⟨(-67649034034162241 : ℚ) / 1152921504606846976, (-58275798314981059 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(443203631217125229 : ℚ) / 144115188075855872, (946088646966838167 : ℚ) / 288230376151711744⟩, ⟨(50751624682223647 : ℚ) / 72057594037927936, (829226740658760239 : ℚ) / 1152921504606846976⟩, ⟨(-8348537092396333 : ℚ) / 144115188075855872, (-56322294684446023 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer55
  offsetRadius := (1663943241661653 : ℚ) / 1152921504606846976
  inputRadius := (2692066512691677837 : ℚ) / 576460752303423488
theorem tangent55_valid : tangent55.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer55_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube55 : JetChecker.Box := ![⟨(238576033373835734064215 : ℚ) / 604462909807314587353088, (541976199290611137279557 : ℚ) / 1208925819614629174706176⟩, ⟨(3816082968208715525720765 : ℚ) / 1208925819614629174706176, (120799650274914929206093 : ℚ) / 37778931862957161709568⟩, ⟨(1738214536878704903890585 : ℚ) / 604462909807314587353088, (443704702733004913107427 : ℚ) / 151115727451828646838272⟩]
def sin55 : Fin 3 → ScaledInterval := ![⟨7005202439046868469, 8083644891555236261⟩, ⟨-1032038284974388776, -276110986606776667⟩, ⟨3731202600790069999, 4879619571973953011⟩]
def cos55 : Fin 3 → ScaledInterval := ![⟨16611440177868616357, 17040870215386794110⟩, ⟨-18444677122070458892, -18417873861071557958⟩, ⟨-18061456743072031242, -17795700654328585618⟩]
def winding55 : Fin 3 → ℤ := ![0, 0, 0]
def reflect55 : Fin 3 → Bool := ![false, true, true]
def field55 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin55 i).toRational 18446744073709551616)
  (fun i => (cos55 i).toRational 18446744073709551616)
theorem sin55_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube55 i) (winding55 i) (reflect55 i)).Included
      ((sin55 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube55 i) (winding55 i)
    (reflect55 i) (sin55 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos55_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube55 i) (winding55 i) (reflect55 i)).Included
      ((cos55 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube55 i) (winding55 i)
    (reflect55 i) (cos55 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed55 {ξ : Fin 2 → ℝ} {x : Space} (hx : state55.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step55.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step55 step55_accepted
    tangent55_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube55 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin55_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding55 i) (reflect55 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos55_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding55 i) (reflect55 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field55 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field55).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state57 : Doubleton 2 := {HyperbolicHalf.state57 with
  parameters := wideParameters
  remainderBox := ![⟨(-20182474808231 : ℚ) / 1152921504606846976, (20182474808231 : ℚ) / 1152921504606846976⟩, ⟨(-1443945779051 : ℚ) / 1152921504606846976, (1443945779051 : ℚ) / 1152921504606846976⟩, ⟨(-909899400077 : ℚ) / 1152921504606846976, (909899400077 : ℚ) / 1152921504606846976⟩]}
def step56 : DoubletonEndpoint 2 := {HyperbolicHalf.step56 with
  input := state56
  output := state57}
theorem step56_valid : step56.Valid := by
  refine ⟨HyperbolicHalf.step56_accepted.2.1.1,?_,
    HyperbolicHalf.step56_accepted.2.1.2.2.1,
    HyperbolicHalf.step56_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step56_accepted : step56.Accepted :=
  ⟨HyperbolicHalf.step56_accepted.1,step56_valid,HyperbolicHalf.step56_accepted.2.2⟩
def tangent56 : DoubletonTangent 2 where
  step := step56
  inputBox := ![⟨(443203631217125229 : ℚ) / 144115188075855872, (946088646966838167 : ℚ) / 288230376151711744⟩, ⟨(50751624682223647 : ℚ) / 72057594037927936, (829226740658760239 : ℚ) / 1152921504606846976⟩, ⟨(-8348537092396333 : ℚ) / 144115188075855872, (-56322294684446023 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1891960554217156397 : ℚ) / 576460752303423488, (4041587342170553997 : ℚ) / 1152921504606846976⟩, ⟨(779861551291053789 : ℚ) / 1152921504606846976, (798448748789367953 : ℚ) / 1152921504606846976⟩, ⟨(-66208231291205033 : ℚ) / 1152921504606846976, (-27235255308002281 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer56
  offsetRadius := (888903412384753 : ℚ) / 576460752303423488
  inputRadius := (2877143856252984431 : ℚ) / 576460752303423488
theorem tangent56_valid : tangent56.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer56_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube56 : JetChecker.Box := ![⟨(414843602172443012662915 : ℚ) / 1208925819614629174706176, (242185757239917096894447 : ℚ) / 604462909807314587353088⟩, ⟨(3768984832990619686540227 : ℚ) / 1208925819614629174706176, (3823302739408410349214379 : ℚ) / 1208925819614629174706176⟩, ⟨(3542417516998957106060075 : ℚ) / 1208925819614629174706176, (3620343457013734368524419 : ℚ) / 1208925819614629174706176⟩]
def sin56 : Fin 3 → ScaledInterval := ![⟨6132991466025301754, 7268279017800228212⟩, ⟨-386856656090786808, 442048134510277929⟩, ⟨2681074063389966141, 3889469757905084159⟩]
def cos56 : Fin 3 → ScaledInterval := ![⟨16976661846585132459, 17380436307524546054⟩, ⟨-18451378647548376470, -18441448233734035261⟩, ⟨-18249201417763734634, -18035010825450553229⟩]
def winding56 : Fin 3 → ℤ := ![0, 0, 0]
def reflect56 : Fin 3 → Bool := ![false, true, true]
def field56 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin56 i).toRational 18446744073709551616)
  (fun i => (cos56 i).toRational 18446744073709551616)
theorem sin56_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube56 i) (winding56 i) (reflect56 i)).Included
      ((sin56 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube56 i) (winding56 i)
    (reflect56 i) (sin56 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos56_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube56 i) (winding56 i) (reflect56 i)).Included
      ((cos56 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube56 i) (winding56 i)
    (reflect56 i) (cos56 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed56 {ξ : Fin 2 → ℝ} {x : Space} (hx : state56.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step56.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step56 step56_accepted
    tangent56_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube56 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin56_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding56 i) (reflect56 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos56_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding56 i) (reflect56 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field56 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field56).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
