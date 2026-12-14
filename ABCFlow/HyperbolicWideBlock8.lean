/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock7
import ABCFlow.HyperbolicHalf.Step32
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state30 : Doubleton 2 := {HyperbolicHalf.state30 with
  parameters := wideParameters
  remainderBox := ![⟨(-1889049168489 : ℚ) / 1152921504606846976, (1889049168489 : ℚ) / 1152921504606846976⟩, ⟨(-166665500989 : ℚ) / 288230376151711744, (166665500989 : ℚ) / 288230376151711744⟩, ⟨(-292019497927 : ℚ) / 1152921504606846976, (292019497927 : ℚ) / 1152921504606846976⟩]}
def step29 : DoubletonEndpoint 2 := {HyperbolicHalf.step29 with
  input := state29
  output := state30}
theorem step29_valid : step29.Valid := by
  refine ⟨HyperbolicHalf.step29_accepted.2.1.1,?_,
    HyperbolicHalf.step29_accepted.2.1.2.2.1,
    HyperbolicHalf.step29_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step29_accepted : step29.Accepted :=
  ⟨HyperbolicHalf.step29_accepted.1,step29_valid,HyperbolicHalf.step29_accepted.2.2⟩
def tangent29 : DoubletonTangent 2 where
  step := step29
  inputBox := ![⟨(1018112280720181401 : ℚ) / 1152921504606846976, (1039820668128065743 : ℚ) / 1152921504606846976⟩, ⟨(13448696656884763 : ℚ) / 9007199254740992, (1729696861544642849 : ℚ) / 1152921504606846976⟩, ⟨(-30326756353718569 : ℚ) / 144115188075855872, (-238964011894805863 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1029693639429024297 : ℚ) / 1152921504606846976, (526886635731775253 : ℚ) / 576460752303423488⟩, ⟨(425283314144573157 : ℚ) / 288230376151711744, (213704396673932099 : ℚ) / 144115188075855872⟩, ⟨(-228530827857998487 : ℚ) / 1152921504606846976, (-224804333504654781 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer29
  offsetRadius := (95438008951997 : ℚ) / 144115188075855872
  inputRadius := (1220193681722365599 : ℚ) / 576460752303423488
theorem tangent29_valid : tangent29.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer29_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube29 : JetChecker.Box := ![⟨(593617850648510499888747 : ℚ) / 604462909807314587353088, (299862050118225572147855 : ℚ) / 302231454903657293676544⟩, ⟨(3907148221878594950274173 : ℚ) / 1208925819614629174706176, (3939075174837475123382649 : ℚ) / 1208925819614629174706176⟩, ⟨(2489590240935262209494181 : ℚ) / 1208925819614629174706176, (2527880048591575679385299 : ℚ) / 1208925819614629174706176⟩]
def sin29 : Fin 3 → ScaledInterval := ![⟨15250062483780569272, 15534814408582607429⟩, ⟨-2151099243466904884, -1661305234472890872⟩, ⟨15673008674524599435, 16622227438200696336⟩]
def cos29 : Fin 3 → ScaledInterval := ![⟨10058294942460307311, 10273603570542983782⟩, ⟨-18371637585573228395, -18321109957207931913⟩, ⟨-9287598160805195043, -8539512245923811465⟩]
def winding29 : Fin 3 → ℤ := ![0, 0, 0]
def reflect29 : Fin 3 → Bool := ![false, true, true]
def field29 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin29 i).toRational 18446744073709551616)
  (fun i => (cos29 i).toRational 18446744073709551616)
theorem sin29_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube29 i) (winding29 i) (reflect29 i)).Included
      ((sin29 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube29 i) (winding29 i)
    (reflect29 i) (sin29 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos29_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube29 i) (winding29 i) (reflect29 i)).Included
      ((cos29 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube29 i) (winding29 i)
    (reflect29 i) (cos29 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed29 {ξ : Fin 2 → ℝ} {x : Space} (hx : state29.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step29.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step29 step29_accepted
    tangent29_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube29 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin29_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding29 i) (reflect29 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos29_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding29 i) (reflect29 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field29 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field29).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state31 : Doubleton 2 := {HyperbolicHalf.state31 with
  parameters := wideParameters
  remainderBox := ![⟨(-2090875888371 : ℚ) / 1152921504606846976, (2090875888371 : ℚ) / 1152921504606846976⟩, ⟨(-683355134375 : ℚ) / 1152921504606846976, (683355134375 : ℚ) / 1152921504606846976⟩, ⟨(-148804793311 : ℚ) / 576460752303423488, (148804793311 : ℚ) / 576460752303423488⟩]}
def step30 : DoubletonEndpoint 2 := {HyperbolicHalf.step30 with
  input := state30
  output := state31}
theorem step30_valid : step30.Valid := by
  refine ⟨HyperbolicHalf.step30_accepted.2.1.1,?_,
    HyperbolicHalf.step30_accepted.2.1.2.2.1,
    HyperbolicHalf.step30_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step30_accepted : step30.Accepted :=
  ⟨HyperbolicHalf.step30_accepted.1,step30_valid,HyperbolicHalf.step30_accepted.2.2⟩
def tangent30 : DoubletonTangent 2 where
  step := step30
  inputBox := ![⟨(1029693639429024297 : ℚ) / 1152921504606846976, (526886635731775253 : ℚ) / 576460752303423488⟩, ⟨(425283314144573157 : ℚ) / 288230376151711744, (213704396673932099 : ℚ) / 144115188075855872⟩, ⟨(-228530827857998487 : ℚ) / 1152921504606846976, (-224804333504654781 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1042530459720701467 : ℚ) / 1152921504606846976, (1069183964467714223 : ℚ) / 1152921504606846976⟩, ⟨(104891484200106391 : ℚ) / 72057594037927936, (1686979465061615581 : ℚ) / 1152921504606846976⟩, ⟨(-215407132925132031 : ℚ) / 1152921504606846976, (-211608649087909507 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer30
  offsetRadius := (760476621975701 : ℚ) / 1152921504606846976
  inputRadius := (2431646233967431171 : ℚ) / 1152921504606846976
theorem tangent30_valid : tangent30.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer30_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube30 : JetChecker.Box := ![⟨(294347065336528950387925 : ℚ) / 302231454903657293676544, (1190433744174767526921607 : ℚ) / 1208925819614629174706176⟩, ⟨(491714574158672642407359 : ℚ) / 151115727451828646838272, (123857440640158558600963 : ℚ) / 37778931862957161709568⟩, ⟨(630875903644403297252555 : ℚ) / 302231454903657293676544, (2560510234537822648723387 : ℚ) / 1208925819614629174706176⟩]
def sin30 : Fin 3 → ScaledInterval := ![⟨15161443095556306728, 15463832439281787782⟩, ⟨-2520763298339571060, -2063712922826015485⟩, ⟨15447422533804716028, 16345274399895526461⟩]
def cos30 : Fin 3 → ScaledInterval := ![⟨10171883856455263743, 10399512359853648624⟩, ⟨-18330692271679737342, -18274039399003802007⟩, ⟨-9703629753556719576, -9005594042310430607⟩]
def winding30 : Fin 3 → ℤ := ![0, 0, 0]
def reflect30 : Fin 3 → Bool := ![false, true, true]
def field30 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin30 i).toRational 18446744073709551616)
  (fun i => (cos30 i).toRational 18446744073709551616)
theorem sin30_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube30 i) (winding30 i) (reflect30 i)).Included
      ((sin30 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube30 i) (winding30 i)
    (reflect30 i) (sin30 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos30_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube30 i) (winding30 i) (reflect30 i)).Included
      ((cos30 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube30 i) (winding30 i)
    (reflect30 i) (cos30 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed30 {ξ : Fin 2 → ℝ} {x : Space} (hx : state30.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step30.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step30 step30_accepted
    tangent30_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube30 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin30_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding30 i) (reflect30 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos30_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding30 i) (reflect30 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field30 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field30).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state32 : Doubleton 2 := {HyperbolicHalf.state32 with
  parameters := wideParameters
  remainderBox := ![⟨(-1154863517805 : ℚ) / 576460752303423488, (1154863517805 : ℚ) / 576460752303423488⟩, ⟨(-698097469035 : ℚ) / 1152921504606846976, (698097469035 : ℚ) / 1152921504606846976⟩, ⟨(-302874106679 : ℚ) / 1152921504606846976, (302874106679 : ℚ) / 1152921504606846976⟩]}
def step31 : DoubletonEndpoint 2 := {HyperbolicHalf.step31 with
  input := state31
  output := state32}
theorem step31_valid : step31.Valid := by
  refine ⟨HyperbolicHalf.step31_accepted.2.1.1,?_,
    HyperbolicHalf.step31_accepted.2.1.2.2.1,
    HyperbolicHalf.step31_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step31_accepted : step31.Accepted :=
  ⟨HyperbolicHalf.step31_accepted.1,step31_valid,HyperbolicHalf.step31_accepted.2.2⟩
def tangent31 : DoubletonTangent 2 where
  step := step31
  inputBox := ![⟨(1042530459720701467 : ℚ) / 1152921504606846976, (1069183964467714223 : ℚ) / 1152921504606846976⟩, ⟨(104891484200106391 : ℚ) / 72057594037927936, (1686979465061615581 : ℚ) / 1152921504606846976⟩, ⟨(-215407132925132031 : ℚ) / 1152921504606846976, (-211608649087909507 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(264335754170741263 : ℚ) / 288230376151711744, (33962114575758733 : ℚ) / 36028797018963968⟩, ⟨(826491667120238329 : ℚ) / 576460752303423488, (1661888075378515235 : ℚ) / 1152921504606846976⟩, ⟨(-25395062879169189 : ℚ) / 144115188075855872, (-199294106419709151 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer31
  offsetRadius := (757709116886387 : ℚ) / 1152921504606846976
  inputRadius := (605953507603290029 : ℚ) / 288230376151711744
theorem tangent31_valid : tangent31.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer31_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube31 : JetChecker.Box := ![⟨(583344627804902139503795 : ℚ) / 604462909807314587353088, (590286246465044083869017 : ℚ) / 604462909807314587353088⟩, ⟨(989536509379496370450295 : ℚ) / 302231454903657293676544, (3985723559867503722636483 : ℚ) / 1208925819614629174706176⟩, ⟨(1278161938366349273312819 : ℚ) / 604462909807314587353088, (2592228549160041064011597 : ℚ) / 1208925819614629174706176⟩]
def sin31 : Fin 3 → ScaledInterval := ![⟨15064711129060659776, 15384471172635349878⟩, ⟨-2858020018620679463, -2432845987939443085⟩, ⟨15214452071671911556, 16067797293856184563⟩]
def cos31 : Fin 3 → ScaledInterval := ![⟨10295756571859665310, 10535275293139530839⟩, ⟨-18285241412804116736, -18224471540908524584⟩, ⟨-10102727603395251728, -9448492609214120723⟩]
def winding31 : Fin 3 → ℤ := ![0, 0, 0]
def reflect31 : Fin 3 → Bool := ![false, true, true]
def field31 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin31 i).toRational 18446744073709551616)
  (fun i => (cos31 i).toRational 18446744073709551616)
theorem sin31_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube31 i) (winding31 i) (reflect31 i)).Included
      ((sin31 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube31 i) (winding31 i)
    (reflect31 i) (sin31 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos31_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube31 i) (winding31 i) (reflect31 i)).Included
      ((cos31 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube31 i) (winding31 i)
    (reflect31 i) (cos31 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed31 {ξ : Fin 2 → ℝ} {x : Space} (hx : state31.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step31.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step31 step31_accepted
    tangent31_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube31 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin31_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding31 i) (reflect31 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos31_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding31 i) (reflect31 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field31 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field31).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state33 : Doubleton 2 := {HyperbolicHalf.state33 with
  parameters := wideParameters
  remainderBox := ![⟨(-2546875185435 : ℚ) / 1152921504606846976, (2546875185435 : ℚ) / 1152921504606846976⟩, ⟨(-710896080291 : ℚ) / 1152921504606846976, (710896080291 : ℚ) / 1152921504606846976⟩, ⟨(-153927405293 : ℚ) / 576460752303423488, (153927405293 : ℚ) / 576460752303423488⟩]}
def step32 : DoubletonEndpoint 2 := {HyperbolicHalf.step32 with
  input := state32
  output := state33}
theorem step32_valid : step32.Valid := by
  refine ⟨HyperbolicHalf.step32_accepted.2.1.1,?_,
    HyperbolicHalf.step32_accepted.2.1.2.2.1,
    HyperbolicHalf.step32_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step32_accepted : step32.Accepted :=
  ⟨HyperbolicHalf.step32_accepted.1,step32_valid,HyperbolicHalf.step32_accepted.2.2⟩
def tangent32 : DoubletonTangent 2 where
  step := step32
  inputBox := ![⟨(264335754170741263 : ℚ) / 288230376151711744, (33962114575758733 : ℚ) / 36028797018963968⟩, ⟨(826491667120238329 : ℚ) / 576460752303423488, (1661888075378515235 : ℚ) / 1152921504606846976⟩, ⟨(-25395062879169189 : ℚ) / 144115188075855872, (-199294106419709151 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(537410398693468085 : ℚ) / 576460752303423488, (1107290120716929425 : ℚ) / 1152921504606846976⟩, ⟨(1625468961125498733 : ℚ) / 1152921504606846976, (817269019922052775 : ℚ) / 576460752303423488⟩, ⟨(-191718523768908825 : ℚ) / 1152921504606846976, (-93893876254370353 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer32
  offsetRadius := (755438973101445 : ℚ) / 1152921504606846976
  inputRadius := (2417652124829300789 : ℚ) / 1152921504606846976
theorem tangent32_valid : tangent32.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer32_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube32 : JetChecker.Box := ![⟨(577564375181820086842567 : ℚ) / 604462909807314587353088, (1169862557153105591727839 : ℚ) / 1208925819614629174706176⟩, ⟨(1990242277645750115261929 : ℚ) / 604462909807314587353088, (4005968539665535610859173 : ℚ) / 1208925819614629174706176⟩, ⟨(1294113328791615791013301 : ℚ) / 604462909807314587353088, (40987611956596381878589 : ℚ) / 18889465931478580854784⟩]
def sin32 : Fin 3 → ScaledInterval := ![⟨14959467705860695017, 15296491411238992487⟩, ⟨-3163513980430196211, -2769568110957096899⟩, ⟨14974173810014836114, 15789255394077139763⟩]
def cos32 : Fin 3 → ScaledInterval := ![⟨10429742270193403391, 10680820539901075830⟩, ⟨-18237151624406358172, -18174066456967472381⟩, ⟨-10487089129846731398, -9871103600059596527⟩]
def winding32 : Fin 3 → ℤ := ![0, 0, 0]
def reflect32 : Fin 3 → Bool := ![false, true, true]
def field32 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin32 i).toRational 18446744073709551616)
  (fun i => (cos32 i).toRational 18446744073709551616)
theorem sin32_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube32 i) (winding32 i) (reflect32 i)).Included
      ((sin32 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube32 i) (winding32 i)
    (reflect32 i) (sin32 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos32_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube32 i) (winding32 i) (reflect32 i)).Included
      ((cos32 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube32 i) (winding32 i)
    (reflect32 i) (cos32 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed32 {ξ : Fin 2 → ℝ} {x : Space} (hx : state32.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step32.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step32 step32_accepted
    tangent32_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube32 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin32_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding32 i) (reflect32 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos32_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding32 i) (reflect32 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field32 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field32).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
