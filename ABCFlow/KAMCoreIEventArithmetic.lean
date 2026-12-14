/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterArithmetic

import ABCFlow.KAMCoreIEventBounds

import ABCFlow.KAMSharedNumeratorCore


/-! Exact selected-target arithmetic. Actual packet and multiplier membership remain premises. -/

set_option autoImplicit false

set_option maxHeartbeats 2000000

set_option maxRecDepth 65536

namespace ABCFlow.KAM.CoreINumerator

open RationalInterval FluxJetBounds CanonicalPacketBounds SharedNumeratorCore

def E : CoreIEventBounds.Context := ⟨⟨(157079632679489661923 : ℚ) / 50000000000000000000, (314159265358979323847 : ℚ) / 100000000000000000000⟩, ⟨(712811975346522803 : ℚ) / 1152921504606846976, (356405987673276369 : ℚ) / 576460752303423488⟩, ![⟨(-18446744073709551617 : ℚ) / 18446744073709551616, (-18446744073709551615 : ℚ) / 18446744073709551616⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(17383093768521886005 : ℚ) / 18446744073709551616, (8691546884261695341 : ℚ) / 9223372036854775808⟩], ![⟨(-1 : ℚ) / 18446744073709551616, (1 : ℚ) / 18446744073709551616⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(6173363585249135277 : ℚ) / 18446744073709551616, (6173363585250402891 : ℚ) / 18446744073709551616⟩], ![⟨(712811975346522803 : ℚ) / 1152921504606846976, (356405987673276369 : ℚ) / 576460752303423488⟩, ⟨(-122085573324131009 : ℚ) / 576460752303423488, (-244171146648236799 : ℚ) / 1152921504606846976⟩, ⟨(-1 : ℚ) / 1152921504606846976, (1 : ℚ) / 1152921504606846976⟩]⟩

def rawA : Fin 2 → PlaneBox := ![![⟨(-8847463559691223 : ℚ) / 9007199254740992, (-283118833621529739 : ℚ) / 288230376151711744⟩, ⟨(6832286320678229 : ℚ) / 36028797018963968, (218633163114282253 : ℚ) / 1152921504606846976⟩], ![⟨(-106863045850825657 : ℚ) / 576460752303423488, (-213726090608561531 : ℚ) / 1152921504606846976⟩, ⟨(-1132475335468202453 : ℚ) / 1152921504606846976, (-141559416832299591 : ℚ) / 144115188075855872⟩]]

def rawH : Fin 3 → PlaneBox := ![![⟨(-103445279918958555 : ℚ) / 1152921504606846976, (-103445245757837855 : ℚ) / 1152921504606846976⟩, ⟨(122771189645215 : ℚ) / 18014398509481984, (7857379270433547 : ℚ) / 1152921504606846976⟩], ![⟨(550767512792622291 : ℚ) / 1152921504606846976, (550767537335426785 : ℚ) / 1152921504606846976⟩, ⟨(59538947013256711 : ℚ) / 576460752303423488, (59538954502772117 : ℚ) / 576460752303423488⟩], ![⟨(-32090109478035147 : ℚ) / 576460752303423488, (-16045047102869151 : ℚ) / 288230376151711744⟩, ⟨(-1775291945120056005 : ℚ) / 1152921504606846976, (-1775291926843890135 : ℚ) / 1152921504606846976⟩]]

def rawK : Fin 4 → PlaneBox := ![![⟨(-3656304303271158237 : ℚ) / 1152921504606846976, (-3656303087046356429 : ℚ) / 1152921504606846976⟩, ⟨(-10259887082541644575 : ℚ) / 576460752303423488, (-20519773239150654713 : ℚ) / 1152921504606846976⟩], ![⟨(1471240394520121277 : ℚ) / 288230376151711744, (5884962402904804593 : ℚ) / 1152921504606846976⟩, ⟨(-1394670350096124051 : ℚ) / 1152921504606846976, (-348667449406568727 : ℚ) / 288230376151711744⟩], ![⟨(-1134201795535724413 : ℚ) / 1152921504606846976, (-567100515330910959 : ℚ) / 576460752303423488⟩, ⟨(-5546771641964735089 : ℚ) / 1152921504606846976, (-1386692787137018921 : ℚ) / 288230376151711744⟩], ![⟨(2403092261118727445 : ℚ) / 144115188075855872, (9612369572871506705 : ℚ) / 576460752303423488⟩, ⟨(-3831131417561393623 : ℚ) / 576460752303423488, (-7662262155847043405 : ℚ) / 1152921504606846976⟩]]

def P : Packet := ⟨rawA,rawH,rawK⟩

def G : Fin 6 → RationalInterval := ![⟨(712811975346522803 : ℚ) / 1152921504606846976, (356405987673276369 : ℚ) / 576460752303423488⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(6173363585249135277 : ℚ) / 18446744073709551616, (6173363585250402891 : ℚ) / 18446744073709551616⟩, ⟨(-314159265358979323847 : ℚ) / 100000000000000000000, (-157079632679489661923 : ℚ) / 50000000000000000000⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-2730529983992779899679247324314090096827 : ℚ) / 922337203685477580800000000000000000000, (-546105996798508709112018900192759017523 : ℚ) / 184467440737095516160000000000000000000⟩]

def Z : RationalComplexBox := ⟨⟨(-39290631 : ℚ) / 40000000, (-1964531549 : ℚ) / 2000000000⟩, ⟨(216165702333162201 : ℚ) / 1152921504606846976, (216165705353195315 : ℚ) / 1152921504606846976⟩⟩

theorem raw1_0_included : ∀ i, (CoreIEventBounds.project E (CoreIQuarterArithmetic.sourceA 0) i).Included (P.A 0 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw1_1_included : ∀ i, (CoreIEventBounds.project E (CoreIQuarterArithmetic.sourceA 1) i).Included (P.A 1 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw2_0_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder2 E (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceH 0)) i).Included (P.H 0 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw2_1_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder2 E (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceH 1)) i).Included (P.H 1 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw2_2_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder2 E (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceH 2)) i).Included (P.H 2 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw3_0_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder3 E (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceH 0) (CoreIQuarterArithmetic.sourceH 0) (CoreIQuarterArithmetic.sourceH 0) (CoreIQuarterArithmetic.sourceK 0)) i).Included (P.K 0 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw3_1_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder3 E (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceH 0) (CoreIQuarterArithmetic.sourceH 1) (CoreIQuarterArithmetic.sourceH 1) (CoreIQuarterArithmetic.sourceK 1)) i).Included (P.K 1 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw3_2_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder3 E (CoreIQuarterArithmetic.sourceA 0) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceH 1) (CoreIQuarterArithmetic.sourceH 1) (CoreIQuarterArithmetic.sourceH 2) (CoreIQuarterArithmetic.sourceK 2)) i).Included (P.K 2 i) := by
  intro i
  fin_cases i <;> decide +kernel

theorem raw3_3_included : ∀ i, (CoreIEventBounds.project E (CoreIEventBounds.remainder3 E (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceA 1) (CoreIQuarterArithmetic.sourceH 2) (CoreIQuarterArithmetic.sourceH 2) (CoreIQuarterArithmetic.sourceH 2) (CoreIQuarterArithmetic.sourceK 3)) i).Included (P.K 3 i) := by
  intro i
  fin_cases i <;> decide +kernel

def rho : RationalInterval := ⟨(712811975346522803 : ℚ) / 1152921504606846976, (356405987673276369 : ℚ) / 576460752303423488⟩

theorem rho_eq : (⟨max (densityFloor .i) (G 0).lo, (G 0).hi⟩ : RationalInterval) = rho := by decide +kernel

def r : RationalInterval := ⟨(576460752303423488 : ℚ) / 356405987673276369, (1152921504606846976 : ℚ) / 712811975346522803⟩

theorem r_eq : rho.positiveReciprocal = r := by decide +kernel

def r2 : RationalInterval := ⟨(332306998946228968225951765070086144 : ℚ) / 127025228049363627087743475053824161, (1329227995784915872903807060280344576 : ℚ) / 508100912197411832298009902998976809⟩

theorem r2_eq : r.pow 2 = r2 := by decide +kernel

def r3 : RationalInterval := ⟨(191561942608236107294793378393788647952342390272950272 : ℚ) / 45272551862356612546579644435674049513332717682551409, (1532495540865888858358347027150309183618739122183602176 : ℚ) / 362180414898807270370217264999531405111451324986675627⟩

theorem r3_eq : r.pow 3 = r3 := by decide +kernel

def e0 : RationalInterval := ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩

theorem e0_eq : (G 1).mul r2 = e0 := by decide +kernel

def e1 : RationalInterval := ⟨(2057787861749711759 : ℚ) / 3801663868514947936, (6173363585250402891 : ℚ) / 11404991605544364848⟩

theorem e1_eq : (G 2).mul r = e1 := by decide +kernel

def j0 : RationalInterval := ⟨(-1622417953020572057030232122659199138019324746904929849822500880384 : ℚ) / 122050233072209196586142922458558168549908791325261020660400390625, (-57393035088102736517261773634402806642658152317672358060013977075712 : ℚ) / 4317526994929944281251873439376263572057029503111973667144775390625⟩

theorem j0_eq : (G 3).mul r3 = j0 := by decide +kernel

def j1 : RationalInterval := ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩

theorem j1_eq : (G 4).mul r2 = j1 := by decide +kernel

def j2 : RationalInterval := ⟨(-9648515844497455475898400439272403169 : ℚ) / 2015016184725152800000000000000000000, (-182035332266169569704006300064253005841 : ℚ) / 38016638685149479360000000000000000000⟩

theorem j2_eq : (G 5).mul r = j2 := by decide +kernel

def C : FluxContext := ⟨G,rho,r,r2,r3,![e0,e1],![j0,j1,j2]⟩

theorem context_eq : mkContext .i G = C := by
  simp only [mkContext, rho_eq, r_eq, r2_eq, r3_eq, e0_eq, e1_eq, j0_eq, j1_eq, j2_eq]
  rfl

end ABCFlow.KAM.CoreINumerator



















