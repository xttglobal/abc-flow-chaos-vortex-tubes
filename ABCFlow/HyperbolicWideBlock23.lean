/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock22
import ABCFlow.HyperbolicHalf.Step92
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state90 : Doubleton 2 := {HyperbolicHalf.state90 with
  parameters := wideParameters
  remainderBox := ![⟨(-16048067472413 : ℚ) / 576460752303423488, (16048067472413 : ℚ) / 576460752303423488⟩, ⟨(-9370225224799 : ℚ) / 576460752303423488, (9370225224799 : ℚ) / 576460752303423488⟩, ⟨(-16862742927423 : ℚ) / 1152921504606846976, (16862742927423 : ℚ) / 1152921504606846976⟩]}
def step89 : DoubletonEndpoint 2 := {HyperbolicHalf.step89 with
  input := state89
  output := state90}
theorem step89_valid : step89.Valid := by
  refine ⟨HyperbolicHalf.step89_accepted.2.1.1,?_,
    HyperbolicHalf.step89_accepted.2.1.2.2.1,
    HyperbolicHalf.step89_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step89_accepted : step89.Accepted :=
  ⟨HyperbolicHalf.step89_accepted.1,step89_valid,HyperbolicHalf.step89_accepted.2.2⟩
def tangent89 : DoubletonTangent 2 where
  step := step89
  inputBox := ![⟨(216567823394097057 : ℚ) / 72057594037927936, (483036746215739349 : ℚ) / 144115188075855872⟩, ⟨(850759024531814071 : ℚ) / 1152921504606846976, (135187172585317187 : ℚ) / 144115188075855872⟩, ⟨(-196574274249471999 : ℚ) / 1152921504606846976, (5052906434268763 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3396693573369784003 : ℚ) / 1152921504606846976, (3810256331965927173 : ℚ) / 1152921504606846976⟩, ⟨(216933301124137203 : ℚ) / 288230376151711744, (1111504645899211943 : ℚ) / 1152921504606846976⟩, ⟨(-208254926913786423 : ℚ) / 1152921504606846976, (5621445374983459 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer89
  offsetRadius := (719051127403039 : ℚ) / 576460752303423488
  inputRadius := (4762045899131752703 : ℚ) / 1152921504606846976
theorem tangent89_valid : tangent89.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer89_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube89 : JetChecker.Box := ![⟨(-296145918334267367839203 : ℚ) / 151115727451828646838272, (-2318896788468386961146095 : ℚ) / 1208925819614629174706176⟩, ⟨(1608684669564779587424861 : ℚ) / 1208925819614629174706176, (204997519590518289169843 : ℚ) / 151115727451828646838272⟩, ⟨(6510982236469212484665299 : ℚ) / 1208925819614629174706176, (1641559100315266161430627 : ℚ) / 302231454903657293676544⟩]
def sin89 : Fin 3 → ScaledInterval := ![⟨-17903088749582567569, -16511014047449862530⟩, ⟨17482516450175594422, 18459997588335609965⟩, ⟨-14743318885335305524, -13556580593756096782⟩]
def cos89 : Fin 3 → ScaledInterval := ![⟨-7218035816390116761, -6056401575130090361⟩, ⟨3727984463312333345, 4580873997815283656⟩, ⟨11409691774122176358, 12244788639630298396⟩]
def winding89 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect89 : Fin 3 → Bool := ![true, false, false]
def field89 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin89 i).toRational 18446744073709551616)
  (fun i => (cos89 i).toRational 18446744073709551616)
theorem sin89_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube89 i) (winding89 i) (reflect89 i)).Included
      ((sin89 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube89 i) (winding89 i)
    (reflect89 i) (sin89 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos89_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube89 i) (winding89 i) (reflect89 i)).Included
      ((cos89 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube89 i) (winding89 i)
    (reflect89 i) (cos89 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed89 {ξ : Fin 2 → ℝ} {x : Space} (hx : state89.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step89.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step89 step89_accepted
    tangent89_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube89 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin89_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding89 i) (reflect89 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos89_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding89 i) (reflect89 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field89 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field89).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state91 : Doubleton 2 := {HyperbolicHalf.state91 with
  parameters := wideParameters
  remainderBox := ![⟨(-33532057017983 : ℚ) / 1152921504606846976, (33532057017983 : ℚ) / 1152921504606846976⟩, ⟨(-154972583663 : ℚ) / 9007199254740992, (154972583663 : ℚ) / 9007199254740992⟩, ⟨(-2233331716377 : ℚ) / 144115188075855872, (2233331716377 : ℚ) / 144115188075855872⟩]}
def step90 : DoubletonEndpoint 2 := {HyperbolicHalf.step90 with
  input := state90
  output := state91}
theorem step90_valid : step90.Valid := by
  refine ⟨HyperbolicHalf.step90_accepted.2.1.1,?_,
    HyperbolicHalf.step90_accepted.2.1.2.2.1,
    HyperbolicHalf.step90_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step90_accepted : step90.Accepted :=
  ⟨HyperbolicHalf.step90_accepted.1,step90_valid,HyperbolicHalf.step90_accepted.2.2⟩
def tangent90 : DoubletonTangent 2 where
  step := step90
  inputBox := ![⟨(3396693573369784003 : ℚ) / 1152921504606846976, (3810256331965927173 : ℚ) / 1152921504606846976⟩, ⟨(216933301124137203 : ℚ) / 288230376151711744, (1111504645899211943 : ℚ) / 1152921504606846976⟩, ⟨(-208254926913786423 : ℚ) / 1152921504606846976, (5621445374983459 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3342301375380362401 : ℚ) / 1152921504606846976, (943674240189815735 : ℚ) / 288230376151711744⟩, ⟨(879356356939235125 : ℚ) / 1152921504606846976, (568705348335365945 : ℚ) / 576460752303423488⟩, ⟨(-220207040267175617 : ℚ) / 1152921504606846976, (3094680340232497 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer90
  offsetRadius := (348348240098113 : ℚ) / 288230376151711744
  inputRadius := (2312451156946291619 : ℚ) / 576460752303423488
theorem tangent90_valid : tangent90.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer90_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube90 : JetChecker.Box := ![⟨(-2406798848534357888062431 : ℚ) / 1208925819614629174706176, (-1180013712581276065494935 : ℚ) / 604462909807314587353088⟩, ⟨(794951974709274485569615 : ℚ) / 604462909807314587353088, (808884709215552966443095 : ℚ) / 604462909807314587353088⟩, ⟨(819700035420452835234823 : ℚ) / 151115727451828646838272, (1652462543568385266787331 : ℚ) / 302231454903657293676544⟩]
def sin90 : Fin 3 → ScaledInterval := ![⟨-17612565040500000804, -16351924941915772222⟩, ⟨17469759142651523549, 18327352011199875135⟩, ⟨-14245951192984650596, -13152443962972069355⟩]
def cos90 : Fin 3 → ScaledInterval := ![⟨-7713902773582446760, -6674760091162870555⟩, ⟨4086193506389316605, 4830953984409437386⟩, ⟨11973113563529572552, 12721458106119943212⟩]
def winding90 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect90 : Fin 3 → Bool := ![true, false, false]
def field90 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin90 i).toRational 18446744073709551616)
  (fun i => (cos90 i).toRational 18446744073709551616)
theorem sin90_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube90 i) (winding90 i) (reflect90 i)).Included
      ((sin90 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube90 i) (winding90 i)
    (reflect90 i) (sin90 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos90_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube90 i) (winding90 i) (reflect90 i)).Included
      ((cos90 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube90 i) (winding90 i)
    (reflect90 i) (cos90 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed90 {ξ : Fin 2 → ℝ} {x : Space} (hx : state90.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step90.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step90 step90_accepted
    tangent90_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube90 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin90_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding90 i) (reflect90 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos90_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding90 i) (reflect90 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field90 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field90).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state92 : Doubleton 2 := {HyperbolicHalf.state92 with
  parameters := wideParameters
  remainderBox := ![⟨(-35318576945997 : ℚ) / 1152921504606846976, (35318576945997 : ℚ) / 1152921504606846976⟩, ⟨(-5261369210917 : ℚ) / 288230376151711744, (5261369210917 : ℚ) / 288230376151711744⟩, ⟨(-18866252046033 : ℚ) / 1152921504606846976, (18866252046033 : ℚ) / 1152921504606846976⟩]}
def step91 : DoubletonEndpoint 2 := {HyperbolicHalf.step91 with
  input := state91
  output := state92}
theorem step91_valid : step91.Valid := by
  refine ⟨HyperbolicHalf.step91_accepted.2.1.1,?_,
    HyperbolicHalf.step91_accepted.2.1.2.2.1,
    HyperbolicHalf.step91_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step91_accepted : step91.Accepted :=
  ⟨HyperbolicHalf.step91_accepted.1,step91_valid,HyperbolicHalf.step91_accepted.2.2⟩
def tangent91 : DoubletonTangent 2 where
  step := step91
  inputBox := ![⟨(3342301375380362401 : ℚ) / 1152921504606846976, (943674240189815735 : ℚ) / 288230376151711744⟩, ⟨(879356356939235125 : ℚ) / 1152921504606846976, (568705348335365945 : ℚ) / 576460752303423488⟩, ⟨(-220207040267175617 : ℚ) / 1152921504606846976, (3094680340232497 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3300079262065474775 : ℚ) / 1152921504606846976, (938964378747614119 : ℚ) / 288230376151711744⟩, ⟨(442571552192311709 : ℚ) / 576460752303423488, (36217285353122375 : ℚ) / 36028797018963968⟩, ⟨(-58023948244036843 : ℚ) / 288230376151711744, (3381100495175527 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer91
  offsetRadius := (678837883429921 : ℚ) / 576460752303423488
  inputRadius := (4515797036461378679 : ℚ) / 1152921504606846976
theorem tangent91_valid : tangent91.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer91_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube91 : JetChecker.Box := ![⟨(-305196685381090017456805 : ℚ) / 151115727451828646838272, (-2398043884900852812335123 : ℚ) / 1208925819614629174706176⟩, ⟨(393491662811318772434987 : ℚ) / 302231454903657293676544, (399657877762298079565985 : ℚ) / 302231454903657293676544⟩, ⟨(412600938091264155832333 : ℚ) / 75557863725914323419136, (6651135807205369516572497 : ℚ) / 1208925819614629174706176⟩]
def sin91 : Fin 3 → ScaledInterval := ![⟨-17330743921846534913, -16186079384348734588⟩, ⟨17457449911894922338, 18207053064120795631⟩, ⟨-13761474277136103198, -12749472978986579511⟩]
def cos91 : Fin 3 → ScaledInterval := ![⟨-8168559662711788915, -7236338820252860987⟩, ⟨4393677628238581296, 5041949341526758193⟩, ⟨12486545298895834250, 13159667878145452908⟩]
def winding91 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect91 : Fin 3 → Bool := ![true, false, false]
def field91 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin91 i).toRational 18446744073709551616)
  (fun i => (cos91 i).toRational 18446744073709551616)
theorem sin91_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube91 i) (winding91 i) (reflect91 i)).Included
      ((sin91 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube91 i) (winding91 i)
    (reflect91 i) (sin91 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos91_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube91 i) (winding91 i) (reflect91 i)).Included
      ((cos91 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube91 i) (winding91 i)
    (reflect91 i) (cos91 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed91 {ξ : Fin 2 → ℝ} {x : Space} (hx : state91.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step91.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step91 step91_accepted
    tangent91_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube91 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin91_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding91 i) (reflect91 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos91_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding91 i) (reflect91 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field91 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field91).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state93 : Doubleton 2 := {HyperbolicHalf.state93 with
  parameters := wideParameters
  remainderBox := ![⟨(-37449769767989 : ℚ) / 1152921504606846976, (37449769767989 : ℚ) / 1152921504606846976⟩, ⟨(-699587120411 : ℚ) / 36028797018963968, (699587120411 : ℚ) / 36028797018963968⟩, ⟨(-2477518992873 : ℚ) / 144115188075855872, (2477518992873 : ℚ) / 144115188075855872⟩]}
def step92 : DoubletonEndpoint 2 := {HyperbolicHalf.step92 with
  input := state92
  output := state93}
theorem step92_valid : step92.Valid := by
  refine ⟨HyperbolicHalf.step92_accepted.2.1.1,?_,
    HyperbolicHalf.step92_accepted.2.1.2.2.1,
    HyperbolicHalf.step92_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step92_accepted : step92.Accepted :=
  ⟨HyperbolicHalf.step92_accepted.1,step92_valid,HyperbolicHalf.step92_accepted.2.2⟩
def tangent92 : DoubletonTangent 2 where
  step := step92
  inputBox := ![⟨(3300079262065474775 : ℚ) / 1152921504606846976, (938964378747614119 : ℚ) / 288230376151711744⟩, ⟨(442571552192311709 : ℚ) / 576460752303423488, (36217285353122375 : ℚ) / 36028797018963968⟩, ⟨(-58023948244036843 : ℚ) / 288230376151711744, (3381100495175527 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3267897405807053569 : ℚ) / 1152921504606846976, (1875766609181393813 : ℚ) / 576460752303423488⟩, ⟨(884923875496349453 : ℚ) / 1152921504606846976, (588108421438808317 : ℚ) / 576460752303423488⟩, ⟨(-243405339067515897 : ℚ) / 1152921504606846976, (14657246835437281 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer92
  offsetRadius := (665349076652561 : ℚ) / 576460752303423488
  inputRadius := (2217431843613649441 : ℚ) / 576460752303423488
theorem tangent92_valid : tangent92.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer92_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube92 : JetChecker.Box := ![⟨(-2473696145877588513933589 : ℚ) / 1208925819614629174706176, (-2433158749369352389594075 : ℚ) / 1208925819614629174706176⟩, ⟨(97543442017469030351535 : ℚ) / 75557863725914323419136, (1582381308897412207105029 : ℚ) / 1208925819614629174706176⟩, ⟨(6643253326461411067931567 : ℚ) / 1208925819614629174706176, (1672577193898672443293783 : ℚ) / 302231454903657293676544⟩]
def sin92 : Fin 3 → ScaledInterval := ![⟨-17059240135371468142, -16016999553246720599⟩, ⟨17447446879708302543, 18099612006207051452⟩, ⟨-13290212267090481746, -12349443354126762746⟩]
def cos92 : Fin 3 → ScaledInterval := ![⟨-8585029291921205036, -7746206593118671704⟩, ⟨4654256738100107107, 5216233451970308310⟩, ⟨12955257682504047425, 13563076639653407748⟩]
def winding92 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect92 : Fin 3 → Bool := ![true, false, false]
def field92 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin92 i).toRational 18446744073709551616)
  (fun i => (cos92 i).toRational 18446744073709551616)
theorem sin92_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube92 i) (winding92 i) (reflect92 i)).Included
      ((sin92 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube92 i) (winding92 i)
    (reflect92 i) (sin92 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos92_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube92 i) (winding92 i) (reflect92 i)).Included
      ((cos92 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube92 i) (winding92 i)
    (reflect92 i) (cos92 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed92 {ξ : Fin 2 → ℝ} {x : Space} (hx : state92.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step92.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step92 step92_accepted
    tangent92_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube92 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin92_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding92 i) (reflect92 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos92_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding92 i) (reflect92 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field92 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field92).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
