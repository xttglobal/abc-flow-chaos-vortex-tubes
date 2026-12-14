/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock29
import ABCFlow.HyperbolicHalf.Step120
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state118 : Doubleton 2 := {HyperbolicHalf.state118 with
  parameters := wideParameters
  remainderBox := ![⟨(-52072716451887 : ℚ) / 576460752303423488, (52072716451887 : ℚ) / 576460752303423488⟩, ⟨(-112218001634605 : ℚ) / 1152921504606846976, (112218001634605 : ℚ) / 1152921504606846976⟩, ⟨(-5070493649961 : ℚ) / 1152921504606846976, (5070493649961 : ℚ) / 1152921504606846976⟩]}
def step117 : DoubletonEndpoint 2 := {HyperbolicHalf.step117 with
  input := state117
  output := state118}
theorem step117_valid : step117.Valid := by
  refine ⟨HyperbolicHalf.step117_accepted.2.1.1,?_,
    HyperbolicHalf.step117_accepted.2.1.2.2.1,
    HyperbolicHalf.step117_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step117_accepted : step117.Accepted :=
  ⟨HyperbolicHalf.step117_accepted.1,step117_valid,HyperbolicHalf.step117_accepted.2.2⟩
def tangent117 : DoubletonTangent 2 where
  step := step117
  inputBox := ![⟨(2990323609284730491 : ℚ) / 1152921504606846976, (4286125169898805319 : ℚ) / 1152921504606846976⟩, ⟨(115810759298906439 : ℚ) / 72057594037927936, (201222137521503543 : ℚ) / 72057594037927936⟩, ⟨(-29918715540834427 : ℚ) / 576460752303423488, (1394279594113327 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(2930347614865815863 : ℚ) / 1152921504606846976, (2143029018678488299 : ℚ) / 576460752303423488⟩, ⟨(990047066657429359 : ℚ) / 576460752303423488, (1722952412744109661 : ℚ) / 576460752303423488⟩, ⟨(-56019034735011559 : ℚ) / 1152921504606846976, (5648798824386535 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer117
  offsetRadius := (31125657159067 : ℚ) / 18014398509481984
  inputRadius := (3572197629113575183 : ℚ) / 576460752303423488
theorem tangent117_valid : tangent117.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer117_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube117 : JetChecker.Box := ![⟨(-2814711798862550164154411 : ℚ) / 1208925819614629174706176, (-2735218163355470848839 : ℚ) / 1180591620717411303424⟩, ⟨(216144661287408558918855 : ℚ) / 151115727451828646838272, (878197035014922831407709 : ℚ) / 604462909807314587353088⟩, ⟨(7339150734875770302299217 : ℚ) / 1208925819614629174706176, (3685459106849378217322309 : ℚ) / 604462909807314587353088⟩]
def sin117 : Fin 3 → ScaledInterval := ![⟨-13618136883934114510, -13331896600075008560⟩, ⟨17828004589942822156, 18755636632712341145⟩, ⟨-3898007657541510879, -3403606850894939940⟩]
def cos117 : Fin 3 → ScaledInterval := ![⟨-12693967117586999898, -12500883775954490413⟩, ⟨1961994899193847801, 2791314084216934652⟩, ⟨18031632849300214998, 18128855815017627752⟩]
def winding117 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect117 : Fin 3 → Bool := ![true, false, false]
def field117 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin117 i).toRational 18446744073709551616)
  (fun i => (cos117 i).toRational 18446744073709551616)
theorem sin117_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube117 i) (winding117 i) (reflect117 i)).Included
      ((sin117 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube117 i) (winding117 i)
    (reflect117 i) (sin117 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos117_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube117 i) (winding117 i) (reflect117 i)).Included
      ((cos117 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube117 i) (winding117 i)
    (reflect117 i) (cos117 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed117 {ξ : Fin 2 → ℝ} {x : Space} (hx : state117.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step117.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step117 step117_accepted
    tangent117_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube117 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin117_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding117 i) (reflect117 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos117_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding117 i) (reflect117 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field117 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field117).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state119 : Doubleton 2 := {HyperbolicHalf.state119 with
  parameters := wideParameters
  remainderBox := ![⟨(-54612132339917 : ℚ) / 576460752303423488, (54612132339917 : ℚ) / 576460752303423488⟩, ⟨(-120203766758817 : ℚ) / 1152921504606846976, (120203766758817 : ℚ) / 1152921504606846976⟩, ⟨(-4819202917307 : ℚ) / 1152921504606846976, (4819202917307 : ℚ) / 1152921504606846976⟩]}
def step118 : DoubletonEndpoint 2 := {HyperbolicHalf.step118 with
  input := state118
  output := state119}
theorem step118_valid : step118.Valid := by
  refine ⟨HyperbolicHalf.step118_accepted.2.1.1,?_,
    HyperbolicHalf.step118_accepted.2.1.2.2.1,
    HyperbolicHalf.step118_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step118_accepted : step118.Accepted :=
  ⟨HyperbolicHalf.step118_accepted.1,step118_valid,HyperbolicHalf.step118_accepted.2.2⟩
def tangent118 : DoubletonTangent 2 where
  step := step118
  inputBox := ![⟨(2930347614865815863 : ℚ) / 1152921504606846976, (2143029018678488299 : ℚ) / 576460752303423488⟩, ⟨(990047066657429359 : ℚ) / 576460752303423488, (1722952412744109661 : ℚ) / 576460752303423488⟩, ⟨(-56019034735011559 : ℚ) / 1152921504606846976, (5648798824386535 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2856180751202937375 : ℚ) / 1152921504606846976, (2139205532499678367 : ℚ) / 576460752303423488⟩, ⟨(2113507151867058117 : ℚ) / 1152921504606846976, (1841940556940317627 : ℚ) / 576460752303423488⟩, ⟨(-26326256811624427 : ℚ) / 576460752303423488, (5749829041557927 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer118
  offsetRadius := (1020687704130735 : ℚ) / 576460752303423488
  inputRadius := (7346993165867248809 : ℚ) / 1152921504606846976
theorem tangent118_valid : tangent118.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer118_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube118 : JetChecker.Box := ![⟨(-2819771761802280957286861 : ℚ) / 1208925819614629174706176, (-701498305776966625033495 : ℚ) / 302231454903657293676544⟩, ⟨(218490310083899242027785 : ℚ) / 151115727451828646838272, (1775857785536922700425401 : ℚ) / 1208925819614629174706176⟩, ⟨(3681186107460722953134301 : ℚ) / 604462909807314587353088, (3697130740981339254396137 : ℚ) / 604462909807314587353088⟩]
def sin118 : Fin 3 → ScaledInterval := ![⟨-13563803484923387406, -13279814308464438595⟩, ⟨17844553946853691695, 18809545691159535999⟩, ⟨-3549201390565691034, -3054692715548331092⟩]
def cos118 : Fin 3 → ScaledInterval := ![⟨-12749559937561317468, -12558649194314963778⟩, ⟨1654279117300472004, 2520018287593015386⟩, ⟨18103157399167835491, 18191212586592730452⟩]
def winding118 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect118 : Fin 3 → Bool := ![true, false, false]
def field118 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin118 i).toRational 18446744073709551616)
  (fun i => (cos118 i).toRational 18446744073709551616)
theorem sin118_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube118 i) (winding118 i) (reflect118 i)).Included
      ((sin118 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube118 i) (winding118 i)
    (reflect118 i) (sin118 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos118_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube118 i) (winding118 i) (reflect118 i)).Included
      ((cos118 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube118 i) (winding118 i)
    (reflect118 i) (cos118 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed118 {ξ : Fin 2 → ℝ} {x : Space} (hx : state118.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step118.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step118 step118_accepted
    tangent118_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube118 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin118_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding118 i) (reflect118 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos118_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding118 i) (reflect118 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field118 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field118).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state120 : Doubleton 2 := {HyperbolicHalf.state120 with
  parameters := wideParameters
  remainderBox := ![⟨(-7180502388855 : ℚ) / 72057594037927936, (7180502388855 : ℚ) / 72057594037927936⟩, ⟨(-64301452314137 : ℚ) / 576460752303423488, (64301452314137 : ℚ) / 576460752303423488⟩, ⟨(-1150667365279 : ℚ) / 288230376151711744, (1150667365279 : ℚ) / 288230376151711744⟩]}
def step119 : DoubletonEndpoint 2 := {HyperbolicHalf.step119 with
  input := state119
  output := state120}
theorem step119_valid : step119.Valid := by
  refine ⟨HyperbolicHalf.step119_accepted.2.1.1,?_,
    HyperbolicHalf.step119_accepted.2.1.2.2.1,
    HyperbolicHalf.step119_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step119_accepted : step119.Accepted :=
  ⟨HyperbolicHalf.step119_accepted.1,step119_valid,HyperbolicHalf.step119_accepted.2.2⟩
def tangent119 : DoubletonTangent 2 where
  step := step119
  inputBox := ![⟨(2856180751202937375 : ℚ) / 1152921504606846976, (2139205532499678367 : ℚ) / 576460752303423488⟩, ⟨(2113507151867058117 : ℚ) / 1152921504606846976, (1841940556940317627 : ℚ) / 576460752303423488⟩, ⟨(-26326256811624427 : ℚ) / 576460752303423488, (5749829041557927 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1382684933151166575 : ℚ) / 576460752303423488, (1065448183030198477 : ℚ) / 288230376151711744⟩, ⟨(1126685999749209411 : ℚ) / 576460752303423488, (3933751117928861469 : ℚ) / 1152921504606846976⟩, ⟨(-24845798816113689 : ℚ) / 576460752303423488, (11761059828069653 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer119
  offsetRadius := (523403337240339 : ℚ) / 288230376151711744
  inputRadius := (1890703353828807355 : ℚ) / 288230376151711744
theorem tangent119_valid : tangent119.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer119_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube119 : JetChecker.Box := ![⟨(-2824627760872204767527301 : ℚ) / 1208925819614629174706176, (-1405436556455324664903651 : ℚ) / 604462909807314587353088⟩, ⟨(110448354115468480328183 : ℚ) / 75557863725914323419136, (1795782439390930362974025 : ℚ) / 1208925819614629174706176⟩, ⟨(923187302024993781227485 : ℚ) / 151115727451828646838272, (7417520430048127717537691 : ℚ) / 1208925819614629174706176⟩]
def sin119 : Fin 3 → ScaledInterval := ![⟨-13512112909103982111, -13229381254607633739⟩, ⟨17857024005396460795, 18859776890425471640⟩, ⟨-3200696056264333432, -2705733793712647074⟩]
def cos119 : Fin 3 → ScaledInterval := ![⟨-12802767589090940615, -12613327877017660427⟩, ⟨1338562811540846866, 2241303881065845158⟩, ⟨18167719017768023317, 18246630095540174949⟩]
def winding119 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect119 : Fin 3 → Bool := ![true, false, false]
def field119 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin119 i).toRational 18446744073709551616)
  (fun i => (cos119 i).toRational 18446744073709551616)
theorem sin119_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube119 i) (winding119 i) (reflect119 i)).Included
      ((sin119 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube119 i) (winding119 i)
    (reflect119 i) (sin119 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos119_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube119 i) (winding119 i) (reflect119 i)).Included
      ((cos119 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube119 i) (winding119 i)
    (reflect119 i) (cos119 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed119 {ξ : Fin 2 → ℝ} {x : Space} (hx : state119.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step119.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step119 step119_accepted
    tangent119_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube119 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin119_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding119 i) (reflect119 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos119_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding119 i) (reflect119 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field119 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field119).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state121 : Doubleton 2 := {HyperbolicHalf.state121 with
  parameters := wideParameters
  remainderBox := ![⟨(-60616072673415 : ℚ) / 576460752303423488, (60616072673415 : ℚ) / 576460752303423488⟩, ⟨(-137417423888407 : ℚ) / 1152921504606846976, (137417423888407 : ℚ) / 1152921504606846976⟩, ⟨(-4417913127649 : ℚ) / 1152921504606846976, (4417913127649 : ℚ) / 1152921504606846976⟩]}
def step120 : DoubletonEndpoint 2 := {HyperbolicHalf.step120 with
  input := state120
  output := state121}
theorem step120_valid : step120.Valid := by
  refine ⟨HyperbolicHalf.step120_accepted.2.1.1,?_,
    HyperbolicHalf.step120_accepted.2.1.2.2.1,
    HyperbolicHalf.step120_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step120_accepted : step120.Accepted :=
  ⟨HyperbolicHalf.step120_accepted.1,step120_valid,HyperbolicHalf.step120_accepted.2.2⟩
def tangent120 : DoubletonTangent 2 where
  step := step120
  inputBox := ![⟨(1382684933151166575 : ℚ) / 576460752303423488, (1065448183030198477 : ℚ) / 288230376151711744⟩, ⟨(1126685999749209411 : ℚ) / 576460752303423488, (3933751117928861469 : ℚ) / 1152921504606846976⟩, ⟨(-24845798816113689 : ℚ) / 576460752303423488, (11761059828069653 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1327547566913899337 : ℚ) / 576460752303423488, (4234635176461974783 : ℚ) / 1152921504606846976⟩, ⟨(2399731866321404569 : ℚ) / 1152921504606846976, (4195588727549389057 : ℚ) / 1152921504606846976⟩, ⟨(-183974567418097 : ℚ) / 4503599627370496, (755219201402495 : ℚ) / 72057594037927936⟩]
  transfer := HyperbolicHalf.transfer120
  offsetRadius := (134327654198745 : ℚ) / 72057594037927936
  inputRadius := (1948426687350701301 : ℚ) / 288230376151711744
theorem tangent120_valid : tangent120.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer120_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube120 : JetChecker.Box := ![⟨(-2829311315787300642144025 : ℚ) / 1208925819614629174706176, (-2815534247755084817684609 : ℚ) / 1208925819614629174706176⟩, ⟨(1786872572593395535108131 : ℚ) / 1208925819614629174706176, (908066594315952668999715 : ℚ) / 604462909807314587353088⟩, ⟨(7408523804808820591930111 : ℚ) / 1208925819614629174706176, (7440688017594047207539229 : ℚ) / 1208925819614629174706176⟩]
def sin120 : Fin 3 → ScaledInterval := ![⟨-13462762283723884896, -13180301012407135923⟩, ⟨17864951709185493066, 18905988384453340539⟩, ⟨-2852715987692524706, -2356979282021289788⟩]
def cos120 : Fin 3 → ScaledInterval := ![⟨-12853955966694358481, -12665300553311951727⟩, ⟨1015392415775812821, 1955818827952361414⟩, ⟨18225366651192740513, 18295143822648973434⟩]
def winding120 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect120 : Fin 3 → Bool := ![true, false, false]
def field120 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin120 i).toRational 18446744073709551616)
  (fun i => (cos120 i).toRational 18446744073709551616)
theorem sin120_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube120 i) (winding120 i) (reflect120 i)).Included
      ((sin120 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube120 i) (winding120 i)
    (reflect120 i) (sin120 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos120_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube120 i) (winding120 i) (reflect120 i)).Included
      ((cos120 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube120 i) (winding120 i)
    (reflect120 i) (cos120 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed120 {ξ : Fin 2 → ℝ} {x : Space} (hx : state120.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step120.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step120 step120_accepted
    tangent120_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube120 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin120_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding120 i) (reflect120 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos120_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding120 i) (reflect120 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field120 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field120).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
