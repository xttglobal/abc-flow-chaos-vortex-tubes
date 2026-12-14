/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock9
import ABCFlow.HyperbolicHalf.Step40
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state38 : Doubleton 2 := {HyperbolicHalf.state38 with
  parameters := wideParameters
  remainderBox := ![⟨(-2031150973129 : ℚ) / 576460752303423488, (2031150973129 : ℚ) / 576460752303423488⟩, ⟨(-47068678737 : ℚ) / 72057594037927936, (47068678737 : ℚ) / 72057594037927936⟩, ⟨(-82713616651 : ℚ) / 288230376151711744, (82713616651 : ℚ) / 288230376151711744⟩]}
def step37 : DoubletonEndpoint 2 := {HyperbolicHalf.step37 with
  input := state37
  output := state38}
theorem step37_valid : step37.Valid := by
  refine ⟨HyperbolicHalf.step37_accepted.2.1.1,?_,
    HyperbolicHalf.step37_accepted.2.1.2.2.1,
    HyperbolicHalf.step37_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step37_accepted : step37.Accepted :=
  ⟨HyperbolicHalf.step37_accepted.1,step37_valid,HyperbolicHalf.step37_accepted.2.2⟩
def tangent37 : DoubletonTangent 2 where
  step := step37
  inputBox := ![⟨(1184255380031146785 : ℚ) / 1152921504606846976, (1231550468652854053 : ℚ) / 1152921504606846976⟩, ⟨(748585003217050881 : ℚ) / 576460752303423488, (753345235871583129 : ℚ) / 576460752303423488⟩, ⟨(-152814270954847001 : ℚ) / 1152921504606846976, (-74322488342985797 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(153065926667862277 : ℚ) / 144115188075855872, (159541071721415501 : ℚ) / 144115188075855872⟩, ⟨(730820539998718675 : ℚ) / 576460752303423488, (1471255799085184177 : ℚ) / 1152921504606846976⟩, ⟨(-144559394794804053 : ℚ) / 1152921504606846976, (-35082383532896847 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer37
  offsetRadius := (380740006689803 : ℚ) / 576460752303423488
  inputRadius := (1221856204685302035 : ℚ) / 576460752303423488
theorem tangent37_valid : tangent37.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer37_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube37 : JetChecker.Box := ![⟨(67714312708452173456427 : ℚ) / 75557863725914323419136, (1102945558480071930667701 : ℚ) / 1208925819614629174706176⟩, ⟨(4061673851219671253723869 : ℚ) / 1208925819614629174706176, (4077093134346845807023755 : ℚ) / 1208925819614629174706176⟩, ⟨(2739874905632746816897225 : ℚ) / 1208925819614629174706176, (1386473091107851733429877 : ℚ) / 604462909807314587353088⟩]
def sin37 : Fin 3 → ScaledInterval := ![⟨14284071665311914301, 14712155166047876129⟩, ⟨-4227533482177165810, -3986297041848959690⟩, ⟨13645072802983692346, 14348878742979716070⟩]
def cos37 : Fin 3 → ScaledInterval := ![⟨11250839491641830307, 11558360733504609831⟩, ⟨-18010010393235347461, -17956739530435722797⟩, ⟨-12257928747881948504, -11767339437045465276⟩]
def winding37 : Fin 3 → ℤ := ![0, 0, 0]
def reflect37 : Fin 3 → Bool := ![false, true, true]
def field37 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin37 i).toRational 18446744073709551616)
  (fun i => (cos37 i).toRational 18446744073709551616)
theorem sin37_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube37 i) (winding37 i) (reflect37 i)).Included
      ((sin37 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube37 i) (winding37 i)
    (reflect37 i) (sin37 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos37_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube37 i) (winding37 i) (reflect37 i)).Included
      ((cos37 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube37 i) (winding37 i)
    (reflect37 i) (cos37 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed37 {ξ : Fin 2 → ℝ} {x : Space} (hx : state37.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step37.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step37 step37_accepted
    tangent37_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube37 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin37_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding37 i) (reflect37 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos37_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding37 i) (reflect37 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field37 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field37).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state39 : Doubleton 2 := {HyperbolicHalf.state39 with
  parameters := wideParameters
  remainderBox := ![⟨(-4444968965491 : ℚ) / 1152921504606846976, (4444968965491 : ℚ) / 1152921504606846976⟩, ⟨(-760427387749 : ℚ) / 1152921504606846976, (760427387749 : ℚ) / 1152921504606846976⟩, ⟨(-41968402291 : ℚ) / 144115188075855872, (41968402291 : ℚ) / 144115188075855872⟩]}
def step38 : DoubletonEndpoint 2 := {HyperbolicHalf.step38 with
  input := state38
  output := state39}
theorem step38_valid : step38.Valid := by
  refine ⟨HyperbolicHalf.step38_accepted.2.1.1,?_,
    HyperbolicHalf.step38_accepted.2.1.2.2.1,
    HyperbolicHalf.step38_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step38_accepted : step38.Accepted :=
  ⟨HyperbolicHalf.step38_accepted.1,step38_valid,HyperbolicHalf.step38_accepted.2.2⟩
def tangent38 : DoubletonTangent 2 where
  step := step38
  inputBox := ![⟨(153065926667862277 : ℚ) / 144115188075855872, (159541071721415501 : ℚ) / 144115188075855872⟩, ⟨(730820539998718675 : ℚ) / 576460752303423488, (1471255799085184177 : ℚ) / 1152921504606846976⟩, ⟨(-144559394794804053 : ℚ) / 1152921504606846976, (-35082383532896847 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(158890471316853359 : ℚ) / 144115188075855872, (331951826733777783 : ℚ) / 288230376151711744⟩, ⟨(356296421105996051 : ℚ) / 288230376151711744, (1434895884801745977 : ℚ) / 1152921504606846976⟩, ⟨(-136811102431095913 : ℚ) / 1152921504606846976, (-66258656897760847 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer38
  offsetRadius := (768520359863357 : ℚ) / 1152921504606846976
  inputRadius := (1233914381579773637 : ℚ) / 576460752303423488
theorem tangent38_valid : tangent38.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer38_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube38 : JetChecker.Box := ![⟨(1065982554299746515546579 : ℚ) / 1208925819614629174706176, (1086637646679869365456715 : ℚ) / 1208925819614629174706176⟩, ⟨(508978075641195056487497 : ℚ) / 151115727451828646838272, (127663844115222413305589 : ℚ) / 37778931862957161709568⟩, ⟨(1384868769419134135969219 : ℚ) / 604462909807314587353088, (350388161599570070067725 : ℚ) / 151115727451828646838272⟩]
def sin38 : Fin 3 → ScaledInterval := ![⟨14113157267143032000, 14561714869235746389⟩, ⟨-4348077299686781525, -4137788246771931574⟩, ⟨13345441352657177910, 14043486948476482831⟩]
def cos38 : Fin 3 → ScaledInterval := ![⟨11446253302566751528, 11765421450958181448⟩, ⟨-17975837850173164718, -17927889422046709510⟩, ⟨-12595098127322619138, -12117587995130585633⟩]
def winding38 : Fin 3 → ℤ := ![0, 0, 0]
def reflect38 : Fin 3 → Bool := ![false, true, true]
def field38 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin38 i).toRational 18446744073709551616)
  (fun i => (cos38 i).toRational 18446744073709551616)
theorem sin38_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube38 i) (winding38 i) (reflect38 i)).Included
      ((sin38 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube38 i) (winding38 i)
    (reflect38 i) (sin38 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos38_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube38 i) (winding38 i) (reflect38 i)).Included
      ((cos38 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube38 i) (winding38 i)
    (reflect38 i) (cos38 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed38 {ξ : Fin 2 → ℝ} {x : Space} (hx : state38.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step38.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step38 step38_accepted
    tangent38_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube38 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin38_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding38 i) (reflect38 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos38_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding38 i) (reflect38 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field38 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field38).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state40 : Doubleton 2 := {HyperbolicHalf.state40 with
  parameters := wideParameters
  remainderBox := ![⟨(-1214924454725 : ℚ) / 288230376151711744, (1214924454725 : ℚ) / 288230376151711744⟩, ⟨(-384030301309 : ℚ) / 576460752303423488, (384030301309 : ℚ) / 576460752303423488⟩, ⟨(-170520391043 : ℚ) / 576460752303423488, (170520391043 : ℚ) / 576460752303423488⟩]}
def step39 : DoubletonEndpoint 2 := {HyperbolicHalf.step39 with
  input := state39
  output := state40}
theorem step39_valid : step39.Valid := by
  refine ⟨HyperbolicHalf.step39_accepted.2.1.1,?_,
    HyperbolicHalf.step39_accepted.2.1.2.2.1,
    HyperbolicHalf.step39_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step39_accepted : step39.Accepted :=
  ⟨HyperbolicHalf.step39_accepted.1,step39_valid,HyperbolicHalf.step39_accepted.2.2⟩
def tangent39 : DoubletonTangent 2 where
  step := step39
  inputBox := ![⟨(158890471316853359 : ℚ) / 144115188075855872, (331951826733777783 : ℚ) / 288230376151711744⟩, ⟨(356296421105996051 : ℚ) / 288230376151711744, (1434895884801745977 : ℚ) / 1152921504606846976⟩, ⟨(-136811102431095913 : ℚ) / 1152921504606846976, (-66258656897760847 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1324607905392630987 : ℚ) / 1152921504606846976, (1386583201074193153 : ℚ) / 1152921504606846976⟩, ⟨(694011962587253187 : ℚ) / 576460752303423488, (174729215721085481 : ℚ) / 144115188075855872⟩, ⟨(-129534867227155865 : ℚ) / 1152921504606846976, (-125171882810586493 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer39
  offsetRadius := (778406609390047 : ℚ) / 1152921504606846976
  inputRadius := (1250552236482561061 : ℚ) / 576460752303423488
theorem tangent39_valid : tangent39.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer39_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube39 : JetChecker.Box := ![⟨(1047344767930381685299133 : ℚ) / 1208925819614629174706176, (1069226695290459258281361 : ℚ) / 1208925819614629174706176⟩, ⟨(2039949351360223516876653 : ℚ) / 604462909807314587353088, (1022824330206810316360065 : ℚ) / 302231454903657293676544⟩, ⟨(2799861151744790328050649 : ℚ) / 1208925819614629174706176, (2833710705103789003117053 : ℚ) / 1208925819614629174706176⟩]
def sin39 : Fin 3 → ScaledInterval := ![⟨13927643425520291033, 14397855744225376593⟩, ⟨-4437215979584939849, -4258339614673912336⟩, ⟨13031696469087201454, 13727877166838897207⟩]
def cos39 : Fin 3 → ScaledInterval := ![⟨11652710289896513030, 11983788685957934817⟩, ⟨-17947728879266391520, -17905953351153960636⟩, ⟨-12929722537985893926, -12462952161338455860⟩]
def winding39 : Fin 3 → ℤ := ![0, 0, 0]
def reflect39 : Fin 3 → Bool := ![false, true, true]
def field39 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin39 i).toRational 18446744073709551616)
  (fun i => (cos39 i).toRational 18446744073709551616)
theorem sin39_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube39 i) (winding39 i) (reflect39 i)).Included
      ((sin39 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube39 i) (winding39 i)
    (reflect39 i) (sin39 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos39_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube39 i) (winding39 i) (reflect39 i)).Included
      ((cos39 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube39 i) (winding39 i)
    (reflect39 i) (cos39 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed39 {ξ : Fin 2 → ℝ} {x : Space} (hx : state39.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step39.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step39 step39_accepted
    tangent39_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube39 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin39_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding39 i) (reflect39 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos39_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding39 i) (reflect39 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field39 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field39).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state41 : Doubleton 2 := {HyperbolicHalf.state41 with
  parameters := wideParameters
  remainderBox := ![⟨(-2654653065015 : ℚ) / 576460752303423488, (2654653065015 : ℚ) / 576460752303423488⟩, ⟨(-388131216207 : ℚ) / 576460752303423488, (388131216207 : ℚ) / 576460752303423488⟩, ⟨(-43363168843 : ℚ) / 144115188075855872, (43363168843 : ℚ) / 144115188075855872⟩]}
def step40 : DoubletonEndpoint 2 := {HyperbolicHalf.step40 with
  input := state40
  output := state41}
theorem step40_valid : step40.Valid := by
  refine ⟨HyperbolicHalf.step40_accepted.2.1.1,?_,
    HyperbolicHalf.step40_accepted.2.1.2.2.1,
    HyperbolicHalf.step40_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step40_accepted : step40.Accepted :=
  ⟨HyperbolicHalf.step40_accepted.1,step40_valid,HyperbolicHalf.step40_accepted.2.2⟩
def tangent40 : DoubletonTangent 2 where
  step := step40
  inputBox := ![⟨(1324607905392630987 : ℚ) / 1152921504606846976, (1386583201074193153 : ℚ) / 1152921504606846976⟩, ⟨(694011962587253187 : ℚ) / 576460752303423488, (174729215721085481 : ℚ) / 144115188075855872⟩, ⟨(-129534867227155865 : ℚ) / 1152921504606846976, (-125171882810586493 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1385540157758371335 : ℚ) / 1152921504606846976, (1453252599512405911 : ℚ) / 1152921504606846976⟩, ⟨(1350364297275183907 : ℚ) / 1152921504606846976, (680140604476629363 : ℚ) / 576460752303423488⟩, ⟨(-122699169597660475 : ℚ) / 1152921504606846976, (-118259535353587573 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer40
  offsetRadius := (791571255735375 : ℚ) / 1152921504606846976
  inputRadius := (2544908854196624393 : ℚ) / 1152921504606846976
theorem tangent40_valid : tangent40.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer40_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube40 : JetChecker.Box := ![⟨(1027427282326823924435385 : ℚ) / 1208925819614629174706176, (525318625077617371013313 : ℚ) / 604462909807314587353088⟩, ⟨(510731626106940912233749 : ℚ) / 151115727451828646838272, (2047601737291482592742717 : ℚ) / 604462909807314587353088⟩, ⟨(2830418222780019445704611 : ℚ) / 1208925819614629174706176, (1432470373116080336143949 : ℚ) / 604462909807314587353088⟩]
def sin40 : Fin 3 → ScaledInterval := ![⟨13726060780008543161, 14219281910870023622⟩, ⟨-4494304530525696583, -4347428636079520181⟩, ⟨12701909173287472534, 13399996972297745493⟩]
def cos40 : Fin 3 → ScaledInterval := ![⟨11870599988707974393, 12213873577286125163⟩, ⟨-17926460006706881459, -17891592225806381701⟩, ⟨-13263047992112347924, -12804987865410771920⟩]
def winding40 : Fin 3 → ℤ := ![0, 0, 0]
def reflect40 : Fin 3 → Bool := ![false, true, true]
def field40 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin40 i).toRational 18446744073709551616)
  (fun i => (cos40 i).toRational 18446744073709551616)
theorem sin40_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube40 i) (winding40 i) (reflect40 i)).Included
      ((sin40 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube40 i) (winding40 i)
    (reflect40 i) (sin40 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos40_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube40 i) (winding40 i) (reflect40 i)).Included
      ((cos40 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube40 i) (winding40 i)
    (reflect40 i) (cos40 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed40 {ξ : Fin 2 → ℝ} {x : Space} (hx : state40.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step40.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step40 step40_accepted
    tangent40_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube40 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin40_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding40 i) (reflect40 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos40_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding40 i) (reflect40 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field40 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field40).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
