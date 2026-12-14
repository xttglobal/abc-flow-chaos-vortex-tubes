/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock5
import ABCFlow.HyperbolicHalf.Step24
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state22 : Doubleton 2 := {HyperbolicHalf.state22 with
  parameters := wideParameters
  remainderBox := ![⟨(-770214861009 : ℚ) / 1152921504606846976, (770214861009 : ℚ) / 1152921504606846976⟩, ⟨(-471949473945 : ℚ) / 1152921504606846976, (471949473945 : ℚ) / 1152921504606846976⟩, ⟨(-234227857015 : ℚ) / 1152921504606846976, (234227857015 : ℚ) / 1152921504606846976⟩]}
def step21 : DoubletonEndpoint 2 := {HyperbolicHalf.step21 with
  input := state21
  output := state22}
theorem step21_valid : step21.Valid := by
  refine ⟨HyperbolicHalf.step21_accepted.2.1.1,?_,
    HyperbolicHalf.step21_accepted.2.1.2.2.1,
    HyperbolicHalf.step21_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step21_accepted : step21.Accepted :=
  ⟨HyperbolicHalf.step21_accepted.1,step21_valid,HyperbolicHalf.step21_accepted.2.2⟩
def tangent21 : DoubletonTangent 2 where
  step := step21
  inputBox := ![⟨(217994536144481925 : ℚ) / 288230376151711744, (440327190051722923 : ℚ) / 576460752303423488⟩, ⟨(442731701793229339 : ℚ) / 288230376151711744, (1776557333537801935 : ℚ) / 1152921504606846976⟩, ⟨(-202615493867252943 : ℚ) / 576460752303423488, (-402355305884496101 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(112995348556752717 : ℚ) / 144115188075855872, (456888645234190943 : ℚ) / 576460752303423488⟩, ⟨(1778282143078837505 : ℚ) / 1152921504606846976, (1784296911483361147 : ℚ) / 1152921504606846976⟩, ⟨(-378341336115186771 : ℚ) / 1152921504606846976, (-375355336718229151 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer21
  offsetRadius := (773780719369919 : ℚ) / 1152921504606846976
  inputRadius := (2468183053785457825 : ℚ) / 1152921504606846976
theorem tangent21_valid : tangent21.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer21_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube21 : JetChecker.Box := ![⟨(617039756847758885024965 : ℚ) / 604462909807314587353088, (1238748617644160496742587 : ℚ) / 1208925819614629174706176⟩, ⟨(3607724352502410114073399 : ℚ) / 1208925819614629174706176, (3660946757147903699971171 : ℚ) / 1208925819614629174706176⟩, ⟨(269508292315227348166777 : ℚ) / 151115727451828646838272, (2211796415491762567204077 : ℚ) / 1208925819614629174706176⟩]
def sin21 : Fin 3 → ScaledInterval := ![⟨15689027077211382200, 15800896078062354765⟩, ⟨2078565935023872890, 2898190679219051946⟩, ⟨17067965810271195066, 18795848848659608500⟩]
def cos21 : Fin 3 → ScaledInterval := ![⟨9568185813152869579, 9654434495566606977⟩, ⟨-18328756295655962440, -18218500045264295556⟩, ⟨-5058825414319898616, -3554725466429391303⟩]
def winding21 : Fin 3 → ℤ := ![0, 0, 0]
def reflect21 : Fin 3 → Bool := ![false, true, true]
def field21 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin21 i).toRational 18446744073709551616)
  (fun i => (cos21 i).toRational 18446744073709551616)
theorem sin21_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube21 i) (winding21 i) (reflect21 i)).Included
      ((sin21 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube21 i) (winding21 i)
    (reflect21 i) (sin21 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos21_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube21 i) (winding21 i) (reflect21 i)).Included
      ((cos21 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube21 i) (winding21 i)
    (reflect21 i) (cos21 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed21 {ξ : Fin 2 → ℝ} {x : Space} (hx : state21.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step21.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step21 step21_accepted
    tangent21_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube21 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin21_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding21 i) (reflect21 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos21_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding21 i) (reflect21 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field21 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field21).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state23 : Doubleton 2 := {HyperbolicHalf.state23 with
  parameters := wideParameters
  remainderBox := ![⟨(-869237290579 : ℚ) / 1152921504606846976, (869237290579 : ℚ) / 1152921504606846976⟩, ⟨(-501099538127 : ℚ) / 1152921504606846976, (501099538127 : ℚ) / 1152921504606846976⟩, ⟨(-242617507005 : ℚ) / 1152921504606846976, (242617507005 : ℚ) / 1152921504606846976⟩]}
def step22 : DoubletonEndpoint 2 := {HyperbolicHalf.step22 with
  input := state22
  output := state23}
theorem step22_valid : step22.Valid := by
  refine ⟨HyperbolicHalf.step22_accepted.2.1.1,?_,
    HyperbolicHalf.step22_accepted.2.1.2.2.1,
    HyperbolicHalf.step22_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step22_accepted : step22.Accepted :=
  ⟨HyperbolicHalf.step22_accepted.1,step22_valid,HyperbolicHalf.step22_accepted.2.2⟩
def tangent22 : DoubletonTangent 2 where
  step := step22
  inputBox := ![⟨(112995348556752717 : ℚ) / 144115188075855872, (456888645234190943 : ℚ) / 576460752303423488⟩, ⟨(1778282143078837505 : ℚ) / 1152921504606846976, (1784296911483361147 : ℚ) / 1152921504606846976⟩, ⟨(-378341336115186771 : ℚ) / 1152921504606846976, (-375355336718229151 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(465035686035979009 : ℚ) / 576460752303423488, (235287035428624291 : ℚ) / 288230376151711744⟩, ⟨(890433168517751327 : ℚ) / 576460752303423488, (1787253059011506175 : ℚ) / 1152921504606846976⟩, ⟨(-22112566928262129 : ℚ) / 72057594037927936, (-175353904475536949 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer22
  offsetRadius := (775408592433407 : ℚ) / 1152921504606846976
  inputRadius := (2473809879716098801 : ℚ) / 1152921504606846976
theorem tangent22_valid : tangent22.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer22_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube22 : JetChecker.Box := ![⟨(1231581706667287714320117 : ℚ) / 1208925819614629174706176, (309336758214415546589737 : ℚ) / 302231454903657293676544⟩, ⟨(913659879083498627499977 : ℚ) / 302231454903657293676544, (1852364014011057610677839 : ℚ) / 604462909807314587353088⟩, ⟨(2205721123625869054594773 : ℚ) / 1208925819614629174706176, (1129257463195018184386835 : ℚ) / 604462909807314587353088⟩]
def sin22 : Fin 3 → ScaledInterval := ![⟨15660443916147134334, 15798406230311302035⟩, ⟨1417370730489248229, 2185375979564299456⟩, ⟨16955868236609514757, 18537191305748221579⟩]
def cos22 : Fin 3 → ScaledInterval := ![⟨9583543048041767661, 9689818778753514810⟩, ⟨-18392049219775149130, -18317154369083383974⟩, ⟨-5698407264595042119, -4337695211552027264⟩]
def winding22 : Fin 3 → ℤ := ![0, 0, 0]
def reflect22 : Fin 3 → Bool := ![false, true, true]
def field22 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin22 i).toRational 18446744073709551616)
  (fun i => (cos22 i).toRational 18446744073709551616)
theorem sin22_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube22 i) (winding22 i) (reflect22 i)).Included
      ((sin22 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube22 i) (winding22 i)
    (reflect22 i) (sin22 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos22_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube22 i) (winding22 i) (reflect22 i)).Included
      ((cos22 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube22 i) (winding22 i)
    (reflect22 i) (cos22 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed22 {ξ : Fin 2 → ℝ} {x : Space} (hx : state22.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step22.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step22 step22_accepted
    tangent22_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube22 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin22_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding22 i) (reflect22 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos22_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding22 i) (reflect22 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field22 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field22).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state24 : Doubleton 2 := {HyperbolicHalf.state24 with
  parameters := wideParameters
  remainderBox := ![⟨(-244642574341 : ℚ) / 288230376151711744, (244642574341 : ℚ) / 288230376151711744⟩, ⟨(-264576679685 : ℚ) / 576460752303423488, (264576679685 : ℚ) / 576460752303423488⟩, ⟨(-125363394611 : ℚ) / 576460752303423488, (125363394611 : ℚ) / 576460752303423488⟩]}
def step23 : DoubletonEndpoint 2 := {HyperbolicHalf.step23 with
  input := state23
  output := state24}
theorem step23_valid : step23.Valid := by
  refine ⟨HyperbolicHalf.step23_accepted.2.1.1,?_,
    HyperbolicHalf.step23_accepted.2.1.2.2.1,
    HyperbolicHalf.step23_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step23_accepted : step23.Accepted :=
  ⟨HyperbolicHalf.step23_accepted.1,step23_valid,HyperbolicHalf.step23_accepted.2.2⟩
def tangent23 : DoubletonTangent 2 where
  step := step23
  inputBox := ![⟨(465035686035979009 : ℚ) / 576460752303423488, (235287035428624291 : ℚ) / 288230376151711744⟩, ⟨(890433168517751327 : ℚ) / 576460752303423488, (1787253059011506175 : ℚ) / 1152921504606846976⟩, ⟨(-22112566928262129 : ℚ) / 72057594037927936, (-175353904475536949 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(951318972221417131 : ℚ) / 1152921504606846976, (120473688993579307 : ℚ) / 144115188075855872⟩, ⟨(1779323952686323637 : ℚ) / 1152921504606846976, (893034362504306387 : ℚ) / 576460752303423488⟩, ⟨(-165663796687642859 : ℚ) / 576460752303423488, (-328130605113378397 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer23
  offsetRadius := (48494162791591 : ℚ) / 72057594037927936
  inputRadius := (618969761886024263 : ℚ) / 288230376151711744
theorem tangent23_valid : tangent23.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer23_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube23 : JetChecker.Box := ![⟨(307011831220080699206965 : ℚ) / 302231454903657293676544, (1234852251592257872062931 : ℚ) / 1208925819614629174706176⟩, ⟨(3698574633809902032146843 : ℚ) / 1208925819614629174706176, (1872844630650549853966551 : ℚ) / 604462909807314587353088⟩, ⟨(1126332693339452398192537 : ℚ) / 604462909807314587353088, (1151375796552648561662629 : ℚ) / 604462909807314587353088⟩]
def sin23 : Fin 3 → ScaledInterval := ![⟨15624064893388464416, 15786592268533750133⟩, ⟨795765551308832343, 1516137668855411819⟩, ⟨16818844519842536932, 18271428456493658787⟩]
def cos23 : Fin 3 → ScaledInterval := ![⟨9613346199067203986, 9738379891216706319⟩, ⟨-18429541339313284169, -18384420711778577848⟩, ⟨-6301332026568218272, -5066086685840906178⟩]
def winding23 : Fin 3 → ℤ := ![0, 0, 0]
def reflect23 : Fin 3 → Bool := ![false, true, true]
def field23 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin23 i).toRational 18446744073709551616)
  (fun i => (cos23 i).toRational 18446744073709551616)
theorem sin23_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube23 i) (winding23 i) (reflect23 i)).Included
      ((sin23 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube23 i) (winding23 i)
    (reflect23 i) (sin23 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos23_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube23 i) (winding23 i) (reflect23 i)).Included
      ((cos23 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube23 i) (winding23 i)
    (reflect23 i) (cos23 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed23 {ξ : Fin 2 → ℝ} {x : Space} (hx : state23.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step23.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step23 step23_accepted
    tangent23_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube23 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin23_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding23 i) (reflect23 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos23_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding23 i) (reflect23 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field23 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field23).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state25 : Doubleton 2 := {HyperbolicHalf.state25 with
  parameters := wideParameters
  remainderBox := ![⟨(-549414629849 : ℚ) / 576460752303423488, (549414629849 : ℚ) / 576460752303423488⟩, ⟨(-555970823607 : ℚ) / 1152921504606846976, (555970823607 : ℚ) / 1152921504606846976⟩, ⟨(-258520533925 : ℚ) / 1152921504606846976, (258520533925 : ℚ) / 1152921504606846976⟩]}
def step24 : DoubletonEndpoint 2 := {HyperbolicHalf.step24 with
  input := state24
  output := state25}
theorem step24_valid : step24.Valid := by
  refine ⟨HyperbolicHalf.step24_accepted.2.1.1,?_,
    HyperbolicHalf.step24_accepted.2.1.2.2.1,
    HyperbolicHalf.step24_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step24_accepted : step24.Accepted :=
  ⟨HyperbolicHalf.step24_accepted.1,step24_valid,HyperbolicHalf.step24_accepted.2.2⟩
def tangent24 : DoubletonTangent 2 where
  step := step24
  inputBox := ![⟨(951318972221417131 : ℚ) / 1152921504606846976, (120473688993579307 : ℚ) / 144115188075855872⟩, ⟨(1779323952686323637 : ℚ) / 1152921504606846976, (893034362504306387 : ℚ) / 576460752303423488⟩, ⟨(-165663796687642859 : ℚ) / 576460752303423488, (-328130605113378397 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1891994943846049 : ℚ) / 2251799813685248, (982705084530105123 : ℚ) / 1152921504606846976⟩, ⟨(887050781031431883 : ℚ) / 576460752303423488, (890594349165292263 : ℚ) / 576460752303423488⟩, ⟨(-155338940246066751 : ℚ) / 576460752303423488, (-307381146755878087 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer24
  offsetRadius := (387705889715049 : ℚ) / 576460752303423488
  inputRadius := (2474831129023631851 : ℚ) / 1152921504606846976
theorem tangent24_valid : tangent24.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer24_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube24 : JetChecker.Box := ![⟨(76470162178759509063157 : ℚ) / 75557863725914323419136, (1231316188883174257079977 : ℚ) / 1208925819614629174706176⟩, ⟨(1869840519787733428125135 : ℚ) / 604462909807314587353088, (3783969470046169248239409 : ℚ) / 1208925819614629174706176⟩, ⟨(2297125479191338565073737 : ℚ) / 1208925819614629174706176, (2344726914754869908766119 : ℚ) / 1208925819614629174706176⟩]
def sin24 : Fin 3 → ScaledInterval := ![⟨15580131890323585557, 15765796080586190247⟩, ⟨213019402582401523, 889146803286705590⟩, ⟨16661434793421254181, 18000852338739796526⟩]
def cos24 : Fin 3 → ScaledInterval := ![⟨9656866750804565624, 9799446497518595188⟩, ⟨-18445514290232349315, -18425315090688588390⟩, ⟨-6869966144513226541, -5744621301370994455⟩]
def winding24 : Fin 3 → ℤ := ![0, 0, 0]
def reflect24 : Fin 3 → Bool := ![false, true, true]
def field24 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin24 i).toRational 18446744073709551616)
  (fun i => (cos24 i).toRational 18446744073709551616)
theorem sin24_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube24 i) (winding24 i) (reflect24 i)).Included
      ((sin24 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube24 i) (winding24 i)
    (reflect24 i) (sin24 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos24_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube24 i) (winding24 i) (reflect24 i)).Included
      ((cos24 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube24 i) (winding24 i)
    (reflect24 i) (cos24 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed24 {ξ : Fin 2 → ℝ} {x : Space} (hx : state24.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step24.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step24 step24_accepted
    tangent24_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube24 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin24_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding24 i) (reflect24 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos24_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding24 i) (reflect24 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field24 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field24).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
