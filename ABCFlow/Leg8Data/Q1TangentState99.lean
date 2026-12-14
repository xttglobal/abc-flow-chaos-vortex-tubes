/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-409989835677 : ℚ) / 576460752303423488, (819979671697 : ℚ) / 1152921504606846976⟩, ⟨(-116237380025 : ℚ) / 1152921504606846976, (14529672503 : ℚ) / 144115188075855872⟩, ⟨(-78708283893 : ℚ) / 1152921504606846976, (78708283895 : ℚ) / 1152921504606846976⟩], ![⟨(-3042748572305 : ℚ) / 576460752303423488, (3042748573447 : ℚ) / 576460752303423488⟩, ⟨(-771753611309 : ℚ) / 1152921504606846976, (771753611295 : ℚ) / 1152921504606846976⟩, ⟨(-501199930849 : ℚ) / 1152921504606846976, (501199930855 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state99, box99⟩

end ABCFlow.Leg8Tangent.Q1
