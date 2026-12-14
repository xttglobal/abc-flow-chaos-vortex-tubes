/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock15
import ABCFlow.HyperbolicHalf.Step64
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state62 : Doubleton 2 := {HyperbolicHalf.state62 with
  parameters := wideParameters
  remainderBox := ![⟨(-28408925246245 : ℚ) / 1152921504606846976, (28408925246245 : ℚ) / 1152921504606846976⟩, ⟨(-1085845092601 : ℚ) / 576460752303423488, (1085845092601 : ℚ) / 576460752303423488⟩, ⟨(-1780684650035 : ℚ) / 1152921504606846976, (1780684650035 : ℚ) / 1152921504606846976⟩]}
def step61 : DoubletonEndpoint 2 := {HyperbolicHalf.step61 with
  input := state61
  output := state62}
theorem step61_valid : step61.Valid := by
  refine ⟨HyperbolicHalf.step61_accepted.2.1.1,?_,
    HyperbolicHalf.step61_accepted.2.1.2.2.1,
    HyperbolicHalf.step61_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step61_accepted : step61.Accepted :=
  ⟨HyperbolicHalf.step61_accepted.1,step61_valid,HyperbolicHalf.step61_accepted.2.2⟩
def tangent61 : DoubletonTangent 2 where
  step := step61
  inputBox := ![⟨(4794559512059910473 : ℚ) / 1152921504606846976, (5135704237629048655 : ℚ) / 1152921504606846976⟩, ⟨(326903564733355955 : ℚ) / 576460752303423488, (84962228053170697 : ℚ) / 144115188075855872⟩, ⟨(-16756963234387221 : ℚ) / 288230376151711744, (-23520677361745899 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5044546944704851363 : ℚ) / 1152921504606846976, (2703723838790902891 : ℚ) / 576460752303423488⟩, ⟨(622666404573858569 : ℚ) / 1152921504606846976, (650705464856971883 : ℚ) / 1152921504606846976⟩, ⟨(-8497917265597301 : ℚ) / 144115188075855872, (-5619679932243419 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer61
  offsetRadius := (603319546997027 : ℚ) / 288230376151711744
  inputRadius := (7822347900949877447 : ℚ) / 1152921504606846976
theorem tangent61_valid : tangent61.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer61_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube61 : JetChecker.Box := ![⟨(8565641944511416722765 : ℚ) / 302231454903657293676544, (64863216920126238311989 : ℚ) / 604462909807314587353088⟩, ⟨(433203200169571449451877 : ℚ) / 151115727451828646838272, (3545238608181163290534309 : ℚ) / 1208925819614629174706176⟩, ⟨(61544182260176619183005 : ℚ) / 18889465931478580854784, (2021218843661542979827667 : ℚ) / 604462909807314587353088⟩]
def sin61 : Fin 3 → ScaledInterval := ![⟨519006422131857504, 1979400488058218004⟩, ⟨3792303054306707365, 5043063031019057735⟩, ⟨-3725735413023926346, -2124159191807310330⟩]
def cos61 : Fin 3 → ScaledInterval := ![⟨18340538939553615132, 18439437486184190802⟩, ⟨-18048090630627677207, -17751219037364457972⟩, ⟨-18322784924733292908, -18069663259017531239⟩]
def winding61 : Fin 3 → ℤ := ![0, 0, 0]
def reflect61 : Fin 3 → Bool := ![false, true, true]
def field61 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin61 i).toRational 18446744073709551616)
  (fun i => (cos61 i).toRational 18446744073709551616)
theorem sin61_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube61 i) (winding61 i) (reflect61 i)).Included
      ((sin61 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube61 i) (winding61 i)
    (reflect61 i) (sin61 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos61_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube61 i) (winding61 i) (reflect61 i)).Included
      ((cos61 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube61 i) (winding61 i)
    (reflect61 i) (cos61 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed61 {ξ : Fin 2 → ℝ} {x : Space} (hx : state61.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step61.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step61 step61_accepted
    tangent61_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube61 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin61_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding61 i) (reflect61 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos61_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding61 i) (reflect61 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field61 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field61).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state63 : Doubleton 2 := {HyperbolicHalf.state63 with
  parameters := wideParameters
  remainderBox := ![⟨(-7521641639473 : ℚ) / 288230376151711744, (7521641639473 : ℚ) / 288230376151711744⟩, ⟨(-2338124793209 : ℚ) / 1152921504606846976, (2338124793209 : ℚ) / 1152921504606846976⟩, ⟨(-511948511327 : ℚ) / 288230376151711744, (511948511327 : ℚ) / 288230376151711744⟩]}
def step62 : DoubletonEndpoint 2 := {HyperbolicHalf.step62 with
  input := state62
  output := state63}
theorem step62_valid : step62.Valid := by
  refine ⟨HyperbolicHalf.step62_accepted.2.1.1,?_,
    HyperbolicHalf.step62_accepted.2.1.2.2.1,
    HyperbolicHalf.step62_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step62_accepted : step62.Accepted :=
  ⟨HyperbolicHalf.step62_accepted.1,step62_valid,HyperbolicHalf.step62_accepted.2.2⟩
def tangent62 : DoubletonTangent 2 where
  step := step62
  inputBox := ![⟨(5044546944704851363 : ℚ) / 1152921504606846976, (2703723838790902891 : ℚ) / 576460752303423488⟩, ⟨(622666404573858569 : ℚ) / 1152921504606846976, (650705464856971883 : ℚ) / 1152921504606846976⟩, ⟨(-8497917265597301 : ℚ) / 144115188075855872, (-5619679932243419 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(165134852385141969 : ℚ) / 36028797018963968, (5668698361630184067 : ℚ) / 1152921504606846976⟩, ⟨(591599332421926587 : ℚ) / 1152921504606846976, (77725318658098865 : ℚ) / 144115188075855872⟩, ⟨(-8648082917752137 : ℚ) / 144115188075855872, (-1334183940079197 : ℚ) / 36028797018963968⟩]
  transfer := HyperbolicHalf.transfer62
  offsetRadius := (2541982778305447 : ℚ) / 1152921504606846976
  inputRadius := (4120982931817897039 : ℚ) / 576460752303423488
theorem tangent62_valid : tangent62.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer62_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube62 : JetChecker.Box := ![⟨(-56001108370303997054509 : ℚ) / 1208925819614629174706176, (22347660104954600738833 : ℚ) / 604462909807314587353088⟩, ⟨(3391607682399961413333663 : ℚ) / 1208925819614629174706176, (869020539149259457234197 : ℚ) / 302231454903657293676544⟩, ⟨(4031987379652925022938811 : ℚ) / 1208925819614629174706176, (4140654418132138709730463 : ℚ) / 1208925819614629174706176⟩]
def sin62 : Fin 3 → ScaledInterval := ![⟨-854753039985575968, 682302093578330526⟩, ⟨4794806040312371506, 6142963991308639672⟩, ⟨-5207192572731445577, -3501094863756867598⟩]
def cos62 : Fin 3 → ScaledInterval := ![⟨18426949523009417596, 18462543684735598544⟩, ⟨-17802734386262977636, -17408540307734971830⟩, ⟨-18106044064153363900, -17706630532466878737⟩]
def winding62 : Fin 3 → ℤ := ![0, 0, 0]
def reflect62 : Fin 3 → Bool := ![false, true, true]
def field62 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin62 i).toRational 18446744073709551616)
  (fun i => (cos62 i).toRational 18446744073709551616)
theorem sin62_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube62 i) (winding62 i) (reflect62 i)).Included
      ((sin62 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube62 i) (winding62 i)
    (reflect62 i) (sin62 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos62_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube62 i) (winding62 i) (reflect62 i)).Included
      ((cos62 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube62 i) (winding62 i)
    (reflect62 i) (cos62 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed62 {ξ : Fin 2 → ℝ} {x : Space} (hx : state62.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step62.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step62 step62_accepted
    tangent62_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube62 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin62_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding62 i) (reflect62 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos62_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding62 i) (reflect62 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field62 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field62).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state64 : Doubleton 2 := {HyperbolicHalf.state64 with
  parameters := wideParameters
  remainderBox := ![⟨(-15854729754027 : ℚ) / 576460752303423488, (15854729754027 : ℚ) / 576460752303423488⟩, ⟨(-2498395373949 : ℚ) / 1152921504606846976, (2498395373949 : ℚ) / 1152921504606846976⟩, ⟨(-586413023689 : ℚ) / 288230376151711744, (586413023689 : ℚ) / 288230376151711744⟩]}
def step63 : DoubletonEndpoint 2 := {HyperbolicHalf.step63 with
  input := state63
  output := state64}
theorem step63_valid : step63.Valid := by
  refine ⟨HyperbolicHalf.step63_accepted.2.1.1,?_,
    HyperbolicHalf.step63_accepted.2.1.2.2.1,
    HyperbolicHalf.step63_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step63_accepted : step63.Accepted :=
  ⟨HyperbolicHalf.step63_accepted.1,step63_valid,HyperbolicHalf.step63_accepted.2.2⟩
def tangent63 : DoubletonTangent 2 where
  step := step63
  inputBox := ![⟨(165134852385141969 : ℚ) / 36028797018963968, (5668698361630184067 : ℚ) / 1152921504606846976⟩, ⟨(591599332421926587 : ℚ) / 1152921504606846976, (77725318658098865 : ℚ) / 144115188075855872⟩, ⟨(-8648082917752137 : ℚ) / 144115188075855872, (-1334183940079197 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(2754170892503891463 : ℚ) / 576460752303423488, (1478378992846324427 : ℚ) / 288230376151711744⟩, ⟨(560594952523117187 : ℚ) / 1152921504606846976, (592883664783102321 : ℚ) / 1152921504606846976⟩, ⟨(-70572958731973955 : ℚ) / 1152921504606846976, (-40217258497605747 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer63
  offsetRadius := (2665650993846573 : ℚ) / 1152921504606846976
  inputRadius := (4322768669074958603 : ℚ) / 576460752303423488
theorem tangent63_valid : tangent63.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer63_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube63 : JetChecker.Box := ![⟨(-9419886108565171853401 : ℚ) / 75557863725914323419136, (-22502444695131826229999 : ℚ) / 604462909807314587353088⟩, ⟨(828392426924041595265765 : ℚ) / 302231454903657293676544, (3402624415543057763781391 : ℚ) / 1208925819614629174706176⟩, ⟨(2064819566195702767438661 : ℚ) / 604462909807314587353088, (2121545211887858542727133 : ℚ) / 604462909807314587353088⟩]
def sin63 : Fin 3 → ScaledInterval := ![⟨-2299622895249625247, -680762590813943047⟩, ⟨5835037515977933055, 7285171983111179268⟩, ⟨-6729809047718575934, -4907891832139305086⟩]
def cos63 : Fin 3 → ScaledInterval := ![⟨18303387534139580944, 18434147432889732435⟩, ⟨-17480229714918500720, -16974724728596579462⟩, ⟨-17766562728641208296, -17200547187645278177⟩]
def winding63 : Fin 3 → ℤ := ![0, 0, 0]
def reflect63 : Fin 3 → Bool := ![false, true, true]
def field63 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin63 i).toRational 18446744073709551616)
  (fun i => (cos63 i).toRational 18446744073709551616)
theorem sin63_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube63 i) (winding63 i) (reflect63 i)).Included
      ((sin63 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube63 i) (winding63 i)
    (reflect63 i) (sin63 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos63_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube63 i) (winding63 i) (reflect63 i)).Included
      ((cos63 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube63 i) (winding63 i)
    (reflect63 i) (cos63 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed63 {ξ : Fin 2 → ℝ} {x : Space} (hx : state63.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step63.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step63 step63_accepted
    tangent63_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube63 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin63_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding63 i) (reflect63 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos63_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding63 i) (reflect63 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field63 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field63).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state65 : Doubleton 2 := {HyperbolicHalf.state65 with
  parameters := wideParameters
  remainderBox := ![⟨(-33241448167165 : ℚ) / 1152921504606846976, (33241448167165 : ℚ) / 1152921504606846976⟩, ⟨(-82904230271 : ℚ) / 36028797018963968, (82904230271 : ℚ) / 36028797018963968⟩, ⟨(-1334645978837 : ℚ) / 576460752303423488, (1334645978837 : ℚ) / 576460752303423488⟩]}
def step64 : DoubletonEndpoint 2 := {HyperbolicHalf.step64 with
  input := state64
  output := state65}
theorem step64_valid : step64.Valid := by
  refine ⟨HyperbolicHalf.step64_accepted.2.1.1,?_,
    HyperbolicHalf.step64_accepted.2.1.2.2.1,
    HyperbolicHalf.step64_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step64_accepted : step64.Accepted :=
  ⟨HyperbolicHalf.step64_accepted.1,step64_valid,HyperbolicHalf.step64_accepted.2.2⟩
def tangent64 : DoubletonTangent 2 where
  step := step64
  inputBox := ![⟨(2754170892503891463 : ℚ) / 576460752303423488, (1478378992846324427 : ℚ) / 288230376151711744⟩, ⟨(560594952523117187 : ℚ) / 1152921504606846976, (592883664783102321 : ℚ) / 1152921504606846976⟩, ⟨(-70572958731973955 : ℚ) / 1152921504606846976, (-40217258497605747 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5710864894432115127 : ℚ) / 1152921504606846976, (6135676738299965031 : ℚ) / 1152921504606846976⟩, ⟨(132400319363578573 : ℚ) / 288230376151711744, (563902367995585455 : ℚ) / 1152921504606846976⟩, ⟨(-72066880502593777 : ℚ) / 1152921504606846976, (-18755160823416123 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer64
  offsetRadius := (1390629882806613 : ℚ) / 576460752303423488
  inputRadius := (281976067725695161 : ℚ) / 36028797018963968
theorem tangent64_valid : tangent64.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer64_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube64 : JetChecker.Box := ![⟨(-62393431226147424120949 : ℚ) / 302231454903657293676544, (-17397878820077562316965 : ℚ) / 151115727451828646838272⟩, ⟨(807969639883323815243955 : ℚ) / 302231454903657293676544, (1662560479107119232311053 : ℚ) / 604462909807314587353088⟩, ⟨(1057883885338700851152215 : ℚ) / 302231454903657293676544, (2174685834412358849170279 : ℚ) / 604462909807314587353088⟩]
def sin64 : Fin 3 → ScaledInterval := ![⟨-3803558784363978284, -2096717628392668171⟩, ⟨6900587482301192999, 8457112290186662338⟩, ⟨-8275185377329067211, -6325096886507048140⟩]
def cos64 : Fin 3 → ScaledInterval := ![⟨18053790615812881524, 18325886101995848845⟩, ⟨-17072679595564696628, -16442201656168099168⟩, ⟨-17293548539758253631, -16540322782272513364⟩]
def winding64 : Fin 3 → ℤ := ![0, 0, 0]
def reflect64 : Fin 3 → Bool := ![false, true, true]
def field64 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin64 i).toRational 18446744073709551616)
  (fun i => (cos64 i).toRational 18446744073709551616)
theorem sin64_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube64 i) (winding64 i) (reflect64 i)).Included
      ((sin64 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube64 i) (winding64 i)
    (reflect64 i) (sin64 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos64_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube64 i) (winding64 i) (reflect64 i)).Included
      ((cos64 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube64 i) (winding64 i)
    (reflect64 i) (cos64 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed64 {ξ : Fin 2 → ℝ} {x : Space} (hx : state64.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step64.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step64 step64_accepted
    tangent64_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube64 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin64_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding64 i) (reflect64 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos64_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding64 i) (reflect64 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field64 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field64).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
