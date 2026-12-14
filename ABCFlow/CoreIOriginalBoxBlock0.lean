/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIOriginalBoxDomain
import ABCFlow.CertificateAssembly
import ABCFlow.ScaledTrigInterval
import ABCFlow.ScaledPolynomial
import ABCFlow.ScaledVariationalChecker
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIOriginalBox

def pSin0 : Array ScaledJetChecker.Box := #[
  ![⟨-18446744073709551617, -18446744073709551615⟩, ⟨-505, -504⟩, ⟨17383093768522637267, 17383093768522637268⟩],
  ![⟨-2, 2⟩, ⟨-12273380488459779502, -12273380488459779498⟩, ⟨-170, -168⟩],
  ![⟨34796852893685003380, 34796852893685003389⟩, ⟨346, 352⟩, ⟨3941686821375844544, 3941686821375844547⟩],
  ![⟨-493, -486⟩, ⟨8804782675429692255, 8804782675429692263⟩, ⟨312, 317⟩],
  ![⟨-11031277841709131322, -11031277841709131312⟩, ⟨-306, -301⟩, ⟨-4695560242379584542, -4695560242379584536⟩],
  ![⟨651, 659⟩, ⟨-3577524474544383494, -3577524474544383487⟩, ⟨-53, -48⟩],
  ![⟨1709439234009583950, 1709439234009583960⟩, ⟨255, 261⟩, ⟨1854060645994084692, 1854060645994084698⟩],
  ![⟨-391, -382⟩, ⟨2027194897828084993, 2027194897828085000⟩, ⟨-91, -87⟩],
  ![⟨-674658203557623344, -674658203557623335⟩, ⟨-172, -167⟩, ⟨9799144018093269, 9799144018093274⟩],
  ![⟨147, 153⟩, ⟨-1126461716554178684, -1126461716554178678⟩, ⟨60, 64⟩]
]
def pCos0 : Array ScaledJetChecker.Box := #[
  ![⟨-1, 1⟩, ⟨18446744073709551615, 18446744073709551616⟩, ⟨6173363585249772115, 6173363585249772116⟩],
  ![⟨35829837842232188880, 35829837842232188886⟩, ⟨-336, -335⟩, ⟨473, 477⟩],
  ![⟨-255, -249⟩, ⟨-4082993400152189193, -4082993400152189189⟩, ⟨-11099088961136249360, -11099088961136249353⟩],
  ![⟨-22576201666503949264, -22576201666503949254⟩, ⟨397, 401⟩, ⟨74, 80⟩],
  ![⟨650, 658⟩, ⟨5406321567774062154, 5406321567774062160⟩, ⟨1985956024980000560, 1985956024980000567⟩],
  ![⟨4480759868639215214, 4480759868639215224⟩, ⟨-283, -277⟩, ⟨-204, -199⟩],
  ![⟨-547, -538⟩, ⟨-3284939745528013961, -3284939745528013953⟩, ⟨1347955671776946491, 1347955671776946498⟩],
  ![⟨-882347274662585802, -882347274662585792⟩, ⟨198, 204⟩, ⟨80, 85⟩],
  ![⟨244, 252⟩, ⟨1537036344106596057, 1537036344106596063⟩, ⟨-893117588538364912, -893117588538364906⟩],
  ![⟨666056852144498593, 666056852144498601⟩, ⟨-141, -136⟩, ⟨13, 17⟩]
]
def position0 : FlowStepCertificate where
  order := 9
  trigOrder := 24
  initialBox := ![⟨(-628318530717958647693 : ℚ) / 400000000000000000000, (-628318530717958647693 : ℚ) / 400000000000000000000⟩, ⟨(-354692480920650484422219746132192649 : ℚ) / 12980742146337069071326240823050240000000000000000000, (-354692480920650484422219746132192649 : ℚ) / 12980742146337069071326240823050240000000000000000000⟩, ⟨(88598652002425693593300351805639371 : ℚ) / 72057594037927936000000000000000000, (88598652002425693593300351805639371 : ℚ) / 72057594037927936000000000000000000⟩]
  outputBox := ![⟨(-870512401029786247 : ℚ) / 576460752303423488, (-1741024802059560577 : ℚ) / 1152921504606846976⟩, ⟨(-11978191501416983 : ℚ) / 576460752303423488, (-23956383002822049 : ℚ) / 1152921504606846976⟩, ⟨(1418297112865083533 : ℚ) / 1152921504606846976, (709148556432547725 : ℚ) / 576460752303423488⟩]
  tubeBox := ![⟨(-905502477179980885 : ℚ) / 576460752303423488, (-435256178054721369 : ℚ) / 288230376151711744⟩, ⟨(-23971449636174267 : ℚ) / 1152921504606846976, (3766658336557 : ℚ) / 288230376151711744⟩, ⟨(708789113414335441 : ℚ) / 576460752303423488, (1418297318075229707 : ℚ) / 1152921504606846976⟩]
  time := (1 : ℚ) / 32
  winding := ![-1, 0, 0]
  reflect := ![true, false, false]
  sinTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable pSin0)
  cosTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable pCos0)

theorem position0_accepted : position0.check = true := by
  apply position0.check_of_parts (by decide +kernel)
  · apply (ScaledJetChecker.valid_iff _ (d := 18446744073709551616) (by decide +kernel) _ _).mpr
    decide +kernel
  · intro i
    constructor
    · apply (ScaledTrigInterval.reducedSin_included_iff position0.trigOrder
        (position0.initialBox i) (position0.winding i) (position0.reflect i)
        (ScaledJetChecker.arrayTable pSin0 0 i)
        (by decide +kernel : 0 < 18446744073709551616)).mpr
      fin_cases i <;> decide +kernel
    · apply (ScaledTrigInterval.reducedCos_included_iff position0.trigOrder
        (position0.initialBox i) (position0.winding i) (position0.reflect i)
        (ScaledJetChecker.arrayTable pCos0 0 i)
        (by decide +kernel : 0 < 18446744073709551616)).mpr
      fin_cases i <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.step_included_iff (position0.order + 1)
      position0.initialBox (ScaledJetChecker.arrayTable pSin0) (ScaledJetChecker.arrayTable pCos0)
      (by decide +kernel : 0 < 18446744073709551616) (RationalInterval.point position0.time) i (position0.outputBox i)).mpr
    fin_cases i <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.step_included_iff (position0.order + 1)
      position0.initialBox (ScaledJetChecker.arrayTable pSin0) (ScaledJetChecker.arrayTable pCos0)
      (by decide +kernel : 0 < 18446744073709551616) ⟨0, position0.time⟩ i (position0.tubeBox i)).mpr
    fin_cases i <;> decide +kernel

def dSin0_0 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨579521556646169839, 579521556646169840⟩, ⟨0, 0⟩],
  ![⟨-1, 1⟩, ⟨-11, -9⟩, ⟨193941936873594317, 193941936873594318⟩],
  ![⟨28, 33⟩, ⟨-401324019105003451, -401324019105003447⟩, ⟨15, 17⟩],
  ![⟨562813776722351078, 562813776722351084⟩, ⟨26, 31⟩, ⟨-361133366852791844, -361133366852791840⟩],
  ![⟨-27, -21⟩, ⟨348788397711672432, 348788397711672437⟩, ⟨-2, 2⟩],
  ![⟨-752522728150126971, -752522728150126963⟩, ⟨-28, -24⟩, ⟨57815570645266243, 57815570645266247⟩]
]
def dCos0_0 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨15, 16⟩, ⟨0, 0⟩],
  ![⟨14, 17⟩, ⟨385579619772575521, 385579619772575523⟩, ⟨-546105996798532323, -546105996798532321⟩],
  ![⟨289760778323084918, 289760778323084922⟩, ⟨-19, -17⟩, ⟨1, 4⟩],
  ![⟨-33, -27⟩, ⟨-458283839743498345, -458283839743498341⟩, ⟨-88788264428314648, -88788264428314644⟩],
  ![⟨-751441988743300288, -751441988743300280⟩, ⟨23, 27⟩, ⟨-13, -8⟩],
  ![⟨20, 26⟩, ⟨321568874534740063, 321568874534740067⟩, ⟨231348895054005917, 231348895054005923⟩]
]
def variation0_0 : EndpointVariation where
  position := position0
  order := 5
  directionBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
  outputBox := ![⟨(2209155483371 : ℚ) / 144115188075855872, (2209191464805 : ℚ) / 144115188075855872⟩, ⟨(18101719186256283 : ℚ) / 576460752303423488, (18101719330182019 : ℚ) / 576460752303423488⟩, ⟨(282951704100101 : ℚ) / 288230376151711744, (282951776062969 : ℚ) / 288230376151711744⟩]
  sinTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dSin0_0)
  cosTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dCos0_0)

theorem variation0_0_valid : variation0_0.Valid := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_, ?_⟩
  · apply (ScaledVariationalChecker.valid_iff _ (d := 18446744073709551616) (by decide +kernel) _ _ _ _).mpr
    decide +kernel
  · intro i
    fin_cases i <;> constructor <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.variational_step_included_iff (variation0_0.order + 1)
      variation0_0.directionBox (ScaledJetChecker.arrayTable dSin0_0)
      (ScaledJetChecker.arrayTable dCos0_0) (by decide +kernel : 0 < 18446744073709551616)
      (RationalInterval.point variation0_0.position.time) i
      (variation0_0.outputBox i)).mpr
    fin_cases i <;> decide +kernel

theorem derivative0_0_mem (i : Fin 3) :
    flowDerivative (position0.time : ℝ) (rationalVector state0.center)
      (rationalVector ![(0 : ℚ) / 1, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000, (0 : ℚ) / 1]) i ∈ variation0_0.outputBox i := by
  apply variation0_0.sound position0_accepted variation0_0_valid
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _

def dSin0_1 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨0, 0⟩, ⟨193941936873594317, 193941936873594318⟩],
  ![⟨-1, 1⟩, ⟨-546105996798532323, -546105996798532321⟩, ⟨14, 15⟩],
  ![⟨376701065576822085, 376701065576822089⟩, ⟨11, 14⟩, ⟨-407615548513819319, -407615548513819316⟩],
  ![⟨-5, 0⟩, ⟨260474289099127655, 260474289099127659⟩, ⟨-2, 1⟩],
  ![⟨-736514350753857853, -736514350753857846⟩, ⟨-21, -17⟩, ⟨138019963043282294, 138019963043282298⟩],
  ![⟨15, 21⟩, ⟨-284151898827189943, -284151898827189939⟩, ⟨-14, -11⟩]
]
def dCos0_1 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨0, 0⟩, ⟨-546105996798532323, -546105996798532322⟩],
  ![⟨193941936873594316, 193941936873594319⟩, ⟨-15, -14⟩, ⟨5, 6⟩],
  ![⟨-2, 2⟩, ⟨-363346868095304554, -363346868095304552⟩, ⟨42097291107363776, 42097291107363780⟩],
  ![⟨-622828133315964722, -622828133315964716⟩, ⟨15, 17⟩, ⟨-17, -13⟩],
  ![⟨6, 12⟩, ⟨353542163683526733, 353542163683526737⟩, ⟨270505531539142803, 270505531539142807⟩],
  ![⟨699057066909228338, 699057066909228346⟩, ⟨-20, -16⟩, ⟨3, 7⟩]
]
def variation0_1 : EndpointVariation where
  position := position0
  order := 5
  directionBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000⟩]
  outputBox := ![⟨(378302719947909 : ℚ) / 1152921504606846976, (378303007799381 : ℚ) / 1152921504606846976⟩, ⟨(-533173663850167 : ℚ) / 576460752303423488, (-533173519924431 : ℚ) / 576460752303423488⟩, ⟨(18104672278390185 : ℚ) / 576460752303423488, (36209344844631843 : ℚ) / 1152921504606846976⟩]
  sinTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dSin0_1)
  cosTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dCos0_1)

theorem variation0_1_valid : variation0_1.Valid := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_, ?_⟩
  · apply (ScaledVariationalChecker.valid_iff _ (d := 18446744073709551616) (by decide +kernel) _ _ _ _).mpr
    decide +kernel
  · intro i
    fin_cases i <;> constructor <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.variational_step_included_iff (variation0_1.order + 1)
      variation0_1.directionBox (ScaledJetChecker.arrayTable dSin0_1)
      (ScaledJetChecker.arrayTable dCos0_1) (by decide +kernel : 0 < 18446744073709551616)
      (RationalInterval.point variation0_1.position.time) i
      (variation0_1.outputBox i)).mpr
    fin_cases i <;> decide +kernel

theorem derivative0_1_mem (i : Fin 3) :
    flowDerivative (position0.time : ℝ) (rationalVector state0.center)
      (rationalVector ![(0 : ℚ) / 1, (0 : ℚ) / 1, (724401945807712299318620741748553971 : ℚ) / 23058430092136939520000000000000000000]) i ∈ variation0_1.outputBox i := by
  apply variation0_1.sound position0_accepted variation0_1_valid
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _

def dSin0_2 : Array ScaledJetChecker.Box := #[
  ![⟨-1, 1⟩, ⟨0, 0⟩, ⟨0, 0⟩],
  ![⟨35829837842232188880, 35829837842232188886⟩, ⟨-1, 1⟩, ⟨6173363585249772114, 6173363585249772117⟩],
  ![⟨-256, -249⟩, ⟨9223372036854775804, 9223372036854775811⟩, ⟨472, 478⟩],
  ![⟨-16580818001050404162, -16580818001050404146⟩, ⟨-199, -192⟩, ⟨-13607556687420805119, -13607556687420805108⟩],
  ![⟨1076, 1091⟩, ⟨-5406273174852613270, -5406273174852613259⟩, ⟨-76, -65⟩],
  ![⟨-2924640964423936147, -2924640964423936124⟩, ⟨377, 387⟩, ⟨6357698996336550601, 6357698996336550616⟩]
]
def dCos0_2 : Array ScaledJetChecker.Box := #[
  ![⟨18446744073709551615, 18446744073709551617⟩, ⟨0, 0⟩, ⟨0, 0⟩],
  ![⟨-2, 2⟩, ⟨-1, 1⟩, ⟨-17383093768522637269, -17383093768522637266⟩],
  ![⟨-31710171101060117332, -31710171101060117321⟩, ⟨251, 254⟩, ⟨166, 172⟩],
  ![⟨727, 738⟩, ⟨6136690244229889747, 6136690244229889753⟩, ⟨3121712101944329472, 3121712101944329482⟩],
  ![⟨3341026270898533051, 3341026270898533072⟩, ⟨-289, -281⟩, ⟨-515, -504⟩],
  ![⟨-1111, -1093⟩, ⟨-6641116056209080590, -6641116056209080577⟩, ⟨6686447223807736347, 6686447223807736362⟩]
]
def variation0_2 : EndpointVariation where
  position := position0
  order := 5
  directionBox := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
  outputBox := ![⟨(1153109784803720781 : ℚ) / 1152921504606846976, (1153109793966317681 : ℚ) / 1152921504606846976⟩, ⟨(562744852310659 : ℚ) / 1152921504606846976, (281377007453779 : ℚ) / 576460752303423488⟩, ⟨(18007247473241973 : ℚ) / 576460752303423488, (36014504109080845 : ℚ) / 1152921504606846976⟩]
  sinTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dSin0_2)
  cosTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dCos0_2)

theorem variation0_2_valid : variation0_2.Valid := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_, ?_⟩
  · apply (ScaledVariationalChecker.valid_iff _ (d := 18446744073709551616) (by decide +kernel) _ _ _ _).mpr
    decide +kernel
  · intro i
    fin_cases i <;> constructor <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.variational_step_included_iff (variation0_2.order + 1)
      variation0_2.directionBox (ScaledJetChecker.arrayTable dSin0_2)
      (ScaledJetChecker.arrayTable dCos0_2) (by decide +kernel : 0 < 18446744073709551616)
      (RationalInterval.point variation0_2.position.time) i
      (variation0_2.outputBox i)).mpr
    fin_cases i <;> decide +kernel

theorem derivative0_2_mem (i : Fin 3) :
    flowDerivative (position0.time : ℝ) (rationalVector state0.center)
      (rationalVector ![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1]) i ∈ variation0_2.outputBox i := by
  apply variation0_2.sound position0_accepted variation0_2_valid
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _

def dSin0_3 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨18446744073709551615, 18446744073709551616⟩, ⟨0, 0⟩],
  ![⟨-1, 1⟩, ⟨-336, -335⟩, ⟨6173363585249772114, 6173363585249772116⟩],
  ![⟨977, 983⟩, ⟨-12774540284413507827, -12774540284413507821⟩, ⟨501, 506⟩],
  ![⟨17914918921116094435, 17914918921116094446⟩, ⟨909, 917⟩, ⟨-11495232090008129171, -11495232090008129162⟩],
  ![⟨-805, -790⟩, ⟨11102279517782916493, 11102279517782916506⟩, ⟨-14, -5⟩],
  ![⟨-23953542394818255834, -23953542394818255812⟩, ⟨-847, -834⟩, ⟨1840326771174560700, 1840326771174560713⟩]
]
def dCos0_3 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨504, 505⟩, ⟨0, 0⟩],
  ![⟨503, 506⟩, ⟨12273380488459779498, 12273380488459779502⟩, ⟨-17383093768522637268, -17383093768522637266⟩],
  ![⟨9223372036854775804, 9223372036854775811⟩, ⟨-590, -584⟩, ⟨87, 91⟩],
  ![⟨-985, -974⟩, ⟨-14587627686862351851, -14587627686862351840⟩, ⟨-2826218234463314431, -2826218234463314423⟩],
  ![⟨-23919141391060121953, -23919141391060121935⟩, ⟨803, 813⟩, ⟨-333, -323⟩],
  ![⟨750, 768⟩, ⟨10235855185340277032, 10235855185340277048⟩, ⟨7364064045338635543, 7364064045338635557⟩]
]
def variation0_3 : EndpointVariation where
  position := position0
  order := 5
  directionBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
  outputBox := ![⟨(140639206094829 : ℚ) / 288230376151711744, (562565986976215 : ℚ) / 1152921504606846976⟩, ⟨(288097808695408863 : ℚ) / 288230376151711744, (1152391243944232351 : ℚ) / 1152921504606846976⟩, ⟨(18013264945522555 : ℚ) / 576460752303423488, (36026539053642009 : ℚ) / 1152921504606846976⟩]
  sinTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dSin0_3)
  cosTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dCos0_3)

theorem variation0_3_valid : variation0_3.Valid := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_, ?_⟩
  · apply (ScaledVariationalChecker.valid_iff _ (d := 18446744073709551616) (by decide +kernel) _ _ _ _).mpr
    decide +kernel
  · intro i
    fin_cases i <;> constructor <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.variational_step_included_iff (variation0_3.order + 1)
      variation0_3.directionBox (ScaledJetChecker.arrayTable dSin0_3)
      (ScaledJetChecker.arrayTable dCos0_3) (by decide +kernel : 0 < 18446744073709551616)
      (RationalInterval.point variation0_3.position.time) i
      (variation0_3.outputBox i)).mpr
    fin_cases i <;> decide +kernel

theorem derivative0_3_mem (i : Fin 3) :
    flowDerivative (position0.time : ℝ) (rationalVector state0.center)
      (rationalVector ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1]) i ∈ variation0_3.outputBox i := by
  apply variation0_3.sound position0_accepted variation0_3_valid
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _

def dSin0_4 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨0, 0⟩, ⟨6173363585249772115, 6173363585249772116⟩],
  ![⟨-1, 1⟩, ⟨-17383093768522637268, -17383093768522637266⟩, ⟨473, 477⟩],
  ![⟨11990767330907090206, 11990767330907090212⟩, ⟨399, 403⟩, ⟨-12974805885417722908, -12974805885417722901⟩],
  ![⟨-90, -79⟩, ⟨8291154131694710983, 8291154131694710992⟩, ⟨-26, -18⟩],
  ![⟨-23443979916118896841, -23443979916118896824⟩, ⟨-624, -614⟩, ⟨4393311872739818151, 4393311872739818162⟩],
  ![⟨557, 575⟩, ⟨-9044835857459083026, -9044835857459083011⟩, ⟨-407, -397⟩]
]
def dCos0_4 : Array ScaledJetChecker.Box := #[
  ![⟨0, 0⟩, ⟨0, 0⟩, ⟨-17383093768522637268, -17383093768522637267⟩],
  ![⟨6173363585249772114, 6173363585249772117⟩, ⟨-476, -474⟩, ⟨168, 170⟩],
  ![⟨-3, 3⟩, ⟨-11565690022865319176, -11565690022865319171⟩, ⟨1339998394103086714, 1339998394103086720⟩],
  ![⟨-19825235222786752860, -19825235222786752848⟩, ⟨503, 510⟩, ⟨-496, -487⟩],
  ![⟨277, 293⟩, ⟨11253596588327448449, 11253596588327448461⟩, ⟨8610458495631034230, 8610458495631034242⟩],
  ![⟨22251677540385100889, 22251677540385100910⟩, ⟨-593, -582⟩, ⟨147, 160⟩]
]
def variation0_4 : EndpointVariation where
  position := position0
  order := 5
  directionBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  outputBox := ![⟨(12041749572963739 : ℚ) / 1152921504606846976, (6020879367780319 : ℚ) / 576460752303423488⟩, ⟨(-33942889651268255 : ℚ) / 1152921504606846976, (-8485720122167839 : ℚ) / 288230376151711744⟩, ⟨(144072404308230249 : ℚ) / 144115188075855872, (1152579243628438891 : ℚ) / 1152921504606846976⟩]
  sinTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dSin0_4)
  cosTable := ScaledJetChecker.rationalTable 18446744073709551616 (ScaledJetChecker.arrayTable dCos0_4)

theorem variation0_4_valid : variation0_4.Valid := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_, ?_⟩
  · apply (ScaledVariationalChecker.valid_iff _ (d := 18446744073709551616) (by decide +kernel) _ _ _ _).mpr
    decide +kernel
  · intro i
    fin_cases i <;> constructor <;> decide +kernel
  · intro i
    apply (ScaledPolynomial.variational_step_included_iff (variation0_4.order + 1)
      variation0_4.directionBox (ScaledJetChecker.arrayTable dSin0_4)
      (ScaledJetChecker.arrayTable dCos0_4) (by decide +kernel : 0 < 18446744073709551616)
      (RationalInterval.point variation0_4.position.time) i
      (variation0_4.outputBox i)).mpr
    fin_cases i <;> decide +kernel

theorem derivative0_4_mem (i : Fin 3) :
    flowDerivative (position0.time : ℝ) (rationalVector state0.center)
      (rationalVector ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]) i ∈ variation0_4.outputBox i := by
  apply variation0_4.sound position0_accepted variation0_4_valid
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _
  · intro k
    fin_cases k <;> exact RationalInterval.mem_point _

def state1 : Doubleton 2 := {
     center := ![(-1741024802059566535 : ℚ) / 1152921504606846976, (-23956383002828007 : ℚ) / 1152921504606846976, (1418297112865089491 : ℚ) / 1152921504606846976],
     frame := ![![(17673387791791 : ℚ) / 1152921504606846976, (36203438516440783 : ℚ) / 1152921504606846976, (1131806960410995 : ℚ) / 1152921504606846976], ![(94575715959741 : ℚ) / 288230376151711744, (-1066347183669739 : ℚ) / 1152921504606846976, (36209344700704971 : ℚ) / 1152921504606846976]],
     parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩],
     remainderFrame := ![![(1153109789385054513 : ℚ) / 1152921504606846976, (562749433590311 : ℚ) / 1152921504606846976, (36014499529779347 : ℚ) / 1152921504606846976], ![(562561405648699 : ℚ) / 1152921504606846976, (1152391239363012901 : ℚ) / 1152921504606846976, (36026534475044595 : ℚ) / 1152921504606846976], ![(12041754153158265 : ℚ) / 1152921504606846976, (-33942885066632013 : ℚ) / 1152921504606846976, (1152579239047104319 : ℚ) / 1152921504606846976]],
     remainderBox := ![⟨(-38731191949 : ℚ) / 1125899906842624, (38731191949 : ℚ) / 1125899906842624⟩, ⟨(-4935372245 : ℚ) / 140737488355328, (4935372245 : ℚ) / 140737488355328⟩, ⟨(-40699599843 : ℚ) / 1125899906842624, (40699599843 : ℚ) / 1125899906842624⟩] }
def step0 : DoubletonEndpoint 2 where
  input := state0
  output := state1
  position := position0
  inverse := ![![(191593225185358125579018993566712255038715113177612288 : ℚ) / 191561942608236107375530144841822407045178710093151399, (-30923361658585753023834348397058411913311349112832 : ℚ) / 191561942608236107375530144841822407045178710093151399, (-2002611243554676363324280760219909190066899144146944 : ℚ) / 191561942608236107375530144841822407045178710093151399], ![(-269646626411121766798103147951289829104325324963840 : ℚ) / 191561942608236107375530144841822407045178710093151399, (191473849324857693159866529272661265914159629466599424 : ℚ) / 191561942608236107375530144841822407045178710093151399, (5641626761088125578909045497850676120029738196533248 : ℚ) / 191561942608236107375530144841822407045178710093151399], ![(-5978261148067501402999224331999925694482908073426944 : ℚ) / 191561942608236107375530144841822407045178710093151399, (-5983992519316666008062477176121839527758063892168704 : ℚ) / 191561942608236107375530144841822407045178710093151399, (191505061344387950565475296161591018114538445658390528 : ℚ) / 191561942608236107375530144841822407045178710093151399]]
  derivativeBox := ![variation0_0.outputBox, variation0_1.outputBox, variation0_2.outputBox, variation0_3.outputBox, variation0_4.outputBox]

theorem step0_valid : step0.Valid := by
  decide +kernel

theorem step0_accepted : step0.Accepted := by
  refine ⟨position0_accepted, step0_valid, ?_⟩
  intro j i
  fin_cases j
  · exact derivative0_0_mem i
  · exact derivative0_1_mem i
  · exact derivative0_2_mem i
  · exact derivative0_3_mem i
  · exact derivative0_4_mem i

def smallState1 : Doubleton 2 := {state1 with
  parameters := smallState0.parameters
  remainderBox := ![⟨(-13943297307 : ℚ) / 1125899906842624, (13943297307 : ℚ) / 1125899906842624⟩, ⟨(-3553485403 : ℚ) / 281474976710656, (3553485403 : ℚ) / 281474976710656⟩, ⟨(-14651927627 : ℚ) / 1125899906842624, (14651927627 : ℚ) / 1125899906842624⟩]}
def smallStep0 : DoubletonEndpoint 2 := {step0 with
  input := smallState0
  output := smallState1}
theorem smallStep0_valid : smallStep0.Valid := by
  refine ⟨step0_accepted.2.1.1,?_,step0_accepted.2.1.2.2.1,
    step0_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem smallStep0_accepted : smallStep0.Accepted :=
  ⟨step0_accepted.1,smallStep0_valid,step0_accepted.2.2⟩
def transfer0 : Fin 3 → JetChecker.Box := ![![⟨(766247767355320385827193367931986167231847762646813793 : ℚ) / 766247770432944429502120579367289628180714840372605596, (383123886755274656557567360122195265902833897628769807 : ℚ) / 383123885216472214751060289683644814090357420186302798⟩, ⟨(-3077576367009553723613067641747196900123799205 : ℚ) / 766247770432944429502120579367289628180714840372605596, (3077652559613665097565033546174140257427207039 : ℚ) / 766247770432944429502120579367289628180714840372605596⟩, ⟨(-3076880553364340218378741751940752418656651195 : ℚ) / 766247770432944429502120579367289628180714840372605596, (3078348373258878602799359435980584738894355049 : ℚ) / 766247770432944429502120579367289628180714840372605596⟩], ![⟨(-1568689299895847494581208810799294101448017207 : ℚ) / 383123885216472214751060289683644814090357420186302798, (1568662733259220661212519138557913383419977449 : ℚ) / 383123885216472214751060289683644814090357420186302798⟩, ⟨(191561941823871755220379601686357977687703441675694153 : ℚ) / 191561942608236107375530144841822407045178710093151399, (191561943392547771797679798416695292032501798777055391 : ℚ) / 191561942608236107375530144841822407045178710093151399⟩, ⟨(-1569784841168139141129152663790314734817152123 : ℚ) / 383123885216472214751060289683644814090357420186302798, (1567567191986461252331521964899281979385570353 : ℚ) / 383123885216472214751060289683644814090357420186302798⟩], ![⟨(-3235352342523768854398662959896015056435276507 : ℚ) / 766247770432944429502120579367289628180714840372605596, (808174852484416424178303073520553160438538460 : ℚ) / 191561942608236107375530144841822407045178710093151399⟩, ⟨(-1617909725969131314143455930076577006664947793 : ℚ) / 383123885216472214751060289683644814090357420186302798, (808058075125607665726704471721239570344954115 : ℚ) / 191561942608236107375530144841822407045178710093151399⟩, ⟨(383123883599494476650389564770011743598433225486459531 : ℚ) / 383123885216472214751060289683644814090357420186302798, (191561943416760176435368105183438308558744686420657777 : ℚ) / 191561942608236107375530144841822407045178710093151399⟩]]
theorem transfer0_valid : DoubletonTangentSemantic.CenterBounds smallStep0 transfer0 := by
  apply DoubletonTangentSemantic.centerBounds_of_columns smallStep0
    (fun j => step0.derivativeBox (Fin.natAdd 2 j)) transfer0
  · intro j k
    rw [show smallStep0.position = step0.position from rfl,
      show smallStep0.input.center = step0.input.center from rfl,
      show smallStep0.input.remainderFrame = step0.input.remainderFrame from rfl]
    simpa only [DoubletonEndpoint.affine,Fin.addCases_right] using
      step0_accepted.2.2 (Fin.natAdd 2 j) k
  · intro i j
    fin_cases i <;> fin_cases j <;> decide +kernel

def tangent0_0 : DoubletonTangent 2 where
  step := smallStep0
  inputBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
  outputBox := ![⟨(-261526642081 : ℚ) / 281474976710656, (261526642109 : ℚ) / 281474976710656⟩, ⟨(562416747490419 : ℚ) / 562949953421312, (1126966318704101 : ℚ) / 1125899906842624⟩, ⟨(-1099272101775 : ℚ) / 1125899906842624, (137409012063 : ℚ) / 140737488355328⟩]
  transfer := transfer0
  offsetRadius := (29310008709 : ℚ) / 1099511627776
  inputRadius := (1 : ℚ) / 1
theorem tangent0_0_valid : DoubletonTangentSemantic.ResidualValid tangent0_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent0_1 : DoubletonTangent 2 where
  step := smallStep0
  inputBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  outputBox := ![⟨(-523053283651 : ℚ) / 562949953421312, (1046106569459 : ℚ) / 1125899906842624⟩, ⟨(-533205932445 : ℚ) / 562949953421312, (1066411858373 : ℚ) / 1125899906842624⟩, ⟨(281200158685897 : ℚ) / 281474976710656, (1126999178941867 : ℚ) / 1125899906842624⟩]
  transfer := transfer0
  offsetRadius := (29310008709 : ℚ) / 1099511627776
  inputRadius := (1 : ℚ) / 1
theorem tangent0_1_valid : DoubletonTangentSemantic.ResidualValid tangent0_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIOriginalBox
