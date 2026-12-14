/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock10
import ABCFlow.HyperbolicHalf.Step44
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state42 : Doubleton 2 := {HyperbolicHalf.state42 with
  parameters := wideParameters
  remainderBox := ![⟨(-2898423404971 : ℚ) / 576460752303423488, (2898423404971 : ℚ) / 576460752303423488⟩, ⟨(-785339905009 : ℚ) / 1152921504606846976, (785339905009 : ℚ) / 1152921504606846976⟩, ⟨(-88383844161 : ℚ) / 288230376151711744, (88383844161 : ℚ) / 288230376151711744⟩]}
def step41 : DoubletonEndpoint 2 := {HyperbolicHalf.step41 with
  input := state41
  output := state42}
theorem step41_valid : step41.Valid := by
  refine ⟨HyperbolicHalf.step41_accepted.2.1.1,?_,
    HyperbolicHalf.step41_accepted.2.1.2.2.1,
    HyperbolicHalf.step41_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step41_accepted : step41.Accepted :=
  ⟨HyperbolicHalf.step41_accepted.1,step41_valid,HyperbolicHalf.step41_accepted.2.2⟩
def tangent41 : DoubletonTangent 2 where
  step := step41
  inputBox := ![⟨(1385540157758371335 : ℚ) / 1152921504606846976, (1453252599512405911 : ℚ) / 1152921504606846976⟩, ⟨(1350364297275183907 : ℚ) / 1152921504606846976, (680140604476629363 : ℚ) / 576460752303423488⟩, ⟨(-122699169597660475 : ℚ) / 1152921504606846976, (-118259535353587573 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1454480810169017341 : ℚ) / 1152921504606846976, (1528414797921890683 : ℚ) / 1152921504606846976⟩, ⟨(164050063159720757 : ℚ) / 144115188075855872, (10331531128024181 : ℚ) / 9007199254740992⟩, ⟨(-116275184002735219 : ℚ) / 1152921504606846976, (-111748948435413805 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer41
  offsetRadius := (808461025383507 : ℚ) / 1152921504606846976
  inputRadius := (1300327336282131621 : ℚ) / 576460752303423488
theorem tangent41_valid : tangent41.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer41_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube41 : JetChecker.Box := ![⟨(503065070615534196035621 : ℚ) / 604462909807314587353088, (1030782793250819057355699 : ℚ) / 1208925819614629174706176⟩, ⟨(1022408237403216765564889 : ℚ) / 302231454903657293676544, (8001752688665702316983 : ℚ) / 2361183241434822606848⟩, ⟨(1430792617588270245181689 : ℚ) / 604462909807314587353088, (724244682495848456389027 : ℚ) / 302231454903657293676544⟩]
def sin41 : Fin 3 → ScaledInterval := ![⟨13506743663935636220, 14024493372475293404⟩, ⟨-4518498284561252289, -4404328107113680666⟩, ⟨12353910819144080484, 13057578868136127437⟩]
def cos41 : Fin 3 → ScaledInterval := ![⟨12100348401104785482, 12456095890597481418⟩, ⟨-17912698435110776591, -17885351092614180450⟩, ⟨-13596154197949357051, -13145087612492044545⟩]
def winding41 : Fin 3 → ℤ := ![0, 0, 0]
def reflect41 : Fin 3 → Bool := ![false, true, true]
def field41 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin41 i).toRational 18446744073709551616)
  (fun i => (cos41 i).toRational 18446744073709551616)
theorem sin41_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube41 i) (winding41 i) (reflect41 i)).Included
      ((sin41 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube41 i) (winding41 i)
    (reflect41 i) (sin41 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos41_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube41 i) (winding41 i) (reflect41 i)).Included
      ((cos41 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube41 i) (winding41 i)
    (reflect41 i) (cos41 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed41 {ξ : Fin 2 → ℝ} {x : Space} (hx : state41.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step41.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step41 step41_accepted
    tangent41_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube41 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin41_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding41 i) (reflect41 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos41_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding41 i) (reflect41 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field41 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field41).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state43 : Doubleton 2 := {HyperbolicHalf.state43 with
  parameters := wideParameters
  remainderBox := ![⟨(-1581402708189 : ℚ) / 288230376151711744, (1581402708189 : ℚ) / 288230376151711744⟩, ⟨(-397824097769 : ℚ) / 576460752303423488, (397824097769 : ℚ) / 576460752303423488⟩, ⟨(-361152143805 : ℚ) / 1152921504606846976, (361152143805 : ℚ) / 1152921504606846976⟩]}
def step42 : DoubletonEndpoint 2 := {HyperbolicHalf.step42 with
  input := state42
  output := state43}
theorem step42_valid : step42.Valid := by
  refine ⟨HyperbolicHalf.step42_accepted.2.1.1,?_,
    HyperbolicHalf.step42_accepted.2.1.2.2.1,
    HyperbolicHalf.step42_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step42_accepted : step42.Accepted :=
  ⟨HyperbolicHalf.step42_accepted.1,step42_valid,HyperbolicHalf.step42_accepted.2.2⟩
def tangent42 : DoubletonTangent 2 where
  step := step42
  inputBox := ![⟨(1454480810169017341 : ℚ) / 1152921504606846976, (1528414797921890683 : ℚ) / 1152921504606846976⟩, ⟨(164050063159720757 : ℚ) / 144115188075855872, (10331531128024181 : ℚ) / 9007199254740992⟩, ⟨(-116275184002735219 : ℚ) / 1152921504606846976, (-111748948435413805 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(95749510444669415 : ℚ) / 72057594037927936, (1612674160079431507 : ℚ) / 1152921504606846976⟩, ⟨(318577257219731919 : ℚ) / 288230376151711744, (1284479095764098529 : ℚ) / 1152921504606846976⟩, ⟨(-110236509021523059 : ℚ) / 1152921504606846976, (-105610879060764733 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer42
  offsetRadius := (414764914920835 : ℚ) / 576460752303423488
  inputRadius := (2669776442256330907 : ℚ) / 1152921504606846976
theorem tangent42_valid : tangent42.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer42_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube42 : JetChecker.Box := ![⟨(983341335202131061316509 : ℚ) / 1208925819614629174706176, (15774457142335641735325 : ℚ) / 18889465931478580854784⟩, ⟨(2045586195078541479082329 : ℚ) / 604462909807314587353088, (4096303246539004504254163 : ℚ) / 1208925819614629174706176⟩, ⟨(2893543613957014144395019 : ℚ) / 1208925819614629174706176, (1465006910009925615424233 : ℚ) / 604462909807314587353088⟩]
def sin42 : Fin 3 → ScaledInterval := ![⟨13267810478503301737, 13811764245466314693⟩, ⟨-4508743846721169705, -4428098085234061706⟩, ⟨11985283759648031128, 12698126423762165105⟩]
def cos42 : Fin 3 → ScaledInterval := ![⟨12342401267103114728, 12710861803317227093⟩, ⟨-17906993048917724245, -17887646138389402707⟩, ⟨-13929929975181543869, -13484465339174647479⟩]
def winding42 : Fin 3 → ℤ := ![0, 0, 0]
def reflect42 : Fin 3 → Bool := ![false, true, true]
def field42 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin42 i).toRational 18446744073709551616)
  (fun i => (cos42 i).toRational 18446744073709551616)
theorem sin42_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube42 i) (winding42 i) (reflect42 i)).Included
      ((sin42 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube42 i) (winding42 i)
    (reflect42 i) (sin42 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos42_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube42 i) (winding42 i) (reflect42 i)).Included
      ((cos42 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube42 i) (winding42 i)
    (reflect42 i) (cos42 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed42 {ξ : Fin 2 → ℝ} {x : Space} (hx : state42.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step42.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step42 step42_accepted
    tangent42_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube42 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin42_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding42 i) (reflect42 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos42_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding42 i) (reflect42 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field42 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field42).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state44 : Doubleton 2 := {HyperbolicHalf.state44 with
  parameters := wideParameters
  remainderBox := ![⟨(-6899124542459 : ℚ) / 1152921504606846976, (6899124542459 : ℚ) / 1152921504606846976⟩, ⟨(-807596702921 : ℚ) / 1152921504606846976, (807596702921 : ℚ) / 1152921504606846976⟩, ⟨(-722668577 : ℚ) / 2251799813685248, (722668577 : ℚ) / 2251799813685248⟩]}
def step43 : DoubletonEndpoint 2 := {HyperbolicHalf.step43 with
  input := state43
  output := state44}
theorem step43_valid : step43.Valid := by
  refine ⟨HyperbolicHalf.step43_accepted.2.1.1,?_,
    HyperbolicHalf.step43_accepted.2.1.2.2.1,
    HyperbolicHalf.step43_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step43_accepted : step43.Accepted :=
  ⟨HyperbolicHalf.step43_accepted.1,step43_valid,HyperbolicHalf.step43_accepted.2.2⟩
def tangent43 : DoubletonTangent 2 where
  step := step43
  inputBox := ![⟨(95749510444669415 : ℚ) / 72057594037927936, (1612674160079431507 : ℚ) / 1152921504606846976⟩, ⟨(318577257219731919 : ℚ) / 288230376151711744, (1284479095764098529 : ℚ) / 1152921504606846976⟩, ⟨(-110236509021523059 : ℚ) / 1152921504606846976, (-105610879060764733 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(101164951200702261 : ℚ) / 72057594037927936, (1706640749005880071 : ℚ) / 1152921504606846976⟩, ⟨(618123701229747591 : ℚ) / 576460752303423488, (1246573338153494137 : ℚ) / 1152921504606846976⟩, ⟨(-52279463910262717 : ℚ) / 576460752303423488, (-12477236504194515 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer43
  offsetRadius := (427615432787111 : ℚ) / 576460752303423488
  inputRadius := (1376853130252593471 : ℚ) / 576460752303423488
theorem tangent43_valid : tangent43.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer43_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube43 : JetChecker.Box := ![⟨(239734089853282635054753 : ℚ) / 302231454903657293676544, (986874534627295179190159 : ℚ) / 1208925819614629174706176⟩, ⟨(4088534944885477235145395 : ℚ) / 1208925819614629174706176, (2047596013937874660998437 : ℚ) / 604462909807314587353088⟩, ⟨(2926480620435477719422495 : ℚ) / 1208925819614629174706176, (1482120912743836390811077 : ℚ) / 604462909807314587353088⟩]
def sin43 : Fin 3 → ScaledInterval := ![⟨13007142607350024740, 13579119355600616830⟩, ⟨-4492958542860372885, -4388362599435512037⟩, ⟨11593350577355505271, 12318899579327675346⟩]
def cos43 : Fin 3 → ScaledInterval := ![⟨12597202622786824217, 12978536205213021140⟩, ⟨-17916668252728635863, -17891728586265578732⟩, ⟨-14265041443949739728, -13824134263087559968⟩]
def winding43 : Fin 3 → ℤ := ![0, 0, 0]
def reflect43 : Fin 3 → Bool := ![false, true, true]
def field43 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin43 i).toRational 18446744073709551616)
  (fun i => (cos43 i).toRational 18446744073709551616)
theorem sin43_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube43 i) (winding43 i) (reflect43 i)).Included
      ((sin43 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube43 i) (winding43 i)
    (reflect43 i) (sin43 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos43_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube43 i) (winding43 i) (reflect43 i)).Included
      ((cos43 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube43 i) (winding43 i)
    (reflect43 i) (cos43 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed43 {ξ : Fin 2 → ℝ} {x : Space} (hx : state43.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step43.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step43 step43_accepted
    tangent43_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube43 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin43_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding43 i) (reflect43 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos43_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding43 i) (reflect43 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field43 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field43).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state45 : Doubleton 2 := {HyperbolicHalf.state45 with
  parameters := wideParameters
  remainderBox := ![⟨(-7521139389709 : ℚ) / 1152921504606846976, (7521139389709 : ℚ) / 1152921504606846976⟩, ⟨(-821656179725 : ℚ) / 1152921504606846976, (821656179725 : ℚ) / 1152921504606846976⟩, ⟨(-380380223961 : ℚ) / 1152921504606846976, (380380223961 : ℚ) / 1152921504606846976⟩]}
def step44 : DoubletonEndpoint 2 := {HyperbolicHalf.step44 with
  input := state44
  output := state45}
theorem step44_valid : step44.Valid := by
  refine ⟨HyperbolicHalf.step44_accepted.2.1.1,?_,
    HyperbolicHalf.step44_accepted.2.1.2.2.1,
    HyperbolicHalf.step44_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step44_accepted : step44.Accepted :=
  ⟨HyperbolicHalf.step44_accepted.1,step44_valid,HyperbolicHalf.step44_accepted.2.2⟩
def tangent44 : DoubletonTangent 2 where
  step := step44
  inputBox := ![⟨(101164951200702261 : ℚ) / 72057594037927936, (1706640749005880071 : ℚ) / 1152921504606846976⟩, ⟨(618123701229747591 : ℚ) / 576460752303423488, (1246573338153494137 : ℚ) / 1152921504606846976⟩, ⟨(-52279463910262717 : ℚ) / 576460752303423488, (-12477236504194515 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(857494193075904545 : ℚ) / 576460752303423488, (1810928940103632253 : ℚ) / 1152921504606846976⟩, ⟨(599176569710109291 : ℚ) / 576460752303423488, (37776946059893955 : ℚ) / 36028797018963968⟩, ⟨(-99220187860553095 : ℚ) / 1152921504606846976, (-94344110363486379 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer44
  offsetRadius := (886008457480393 : ℚ) / 1152921504606846976
  inputRadius := (2853848953924089185 : ℚ) / 1152921504606846976
theorem tangent44_valid : tangent44.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer44_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube44 : JetChecker.Box := ![⟨(932777811597782315120207 : ℚ) / 1208925819614629174706176, (481294001607867091610591 : ℚ) / 604462909807314587353088⟩, ⟨(255181785043605800068065 : ℚ) / 75557863725914323419136, (4092186589138323510272567 : ℚ) / 1208925819614629174706176⟩, ⟨(1480295090756762812028061 : ℚ) / 604462909807314587353088, (1499932950895818682338381 : ℚ) / 604462909807314587353088⟩]
def sin44 : Fin 3 → ScaledInterval := ![⟨12722362188075941533, 13324309613882442884⟩, ⟨-4449524697511694440, -4303871503490513738⟩, ⟨11175162902328266248, 11916900233699758111⟩]
def cos44 : Fin 3 → ScaledInterval := ![⟨12865167487745717928, 13259408333372252693⟩, ⟨-17936992827243355769, -17902754385129288424⟩, ⟨-14601891746202525209, -14164876563559335838⟩]
def winding44 : Fin 3 → ℤ := ![0, 0, 0]
def reflect44 : Fin 3 → Bool := ![false, true, true]
def field44 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin44 i).toRational 18446744073709551616)
  (fun i => (cos44 i).toRational 18446744073709551616)
theorem sin44_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube44 i) (winding44 i) (reflect44 i)).Included
      ((sin44 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube44 i) (winding44 i)
    (reflect44 i) (sin44 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos44_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube44 i) (winding44 i) (reflect44 i)).Included
      ((cos44 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube44 i) (winding44 i)
    (reflect44 i) (cos44 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed44 {ξ : Fin 2 → ℝ} {x : Space} (hx : state44.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step44.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step44 step44_accepted
    tangent44_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube44 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin44_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding44 i) (reflect44 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos44_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding44 i) (reflect44 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field44 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field44).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
