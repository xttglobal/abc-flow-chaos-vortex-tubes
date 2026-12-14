/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-5381449605 : ℚ) / 576460752303423488, (10762899747 : ℚ) / 1152921504606846976⟩, ⟨(-9078658329 : ℚ) / 1152921504606846976, (283708073 : ℚ) / 36028797018963968⟩, ⟨(-4304204431 : ℚ) / 576460752303423488, (8608408861 : ℚ) / 1152921504606846976⟩], ![⟨(-207296620147 : ℚ) / 1152921504606846976, (207296618385 : ℚ) / 1152921504606846976⟩, ⟨(-74976261155 : ℚ) / 1152921504606846976, (9372032643 : ℚ) / 144115188075855872⟩, ⟨(-1104185605 : ℚ) / 18014398509481984, (1104185605 : ℚ) / 18014398509481984⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state64, box64⟩

end ABCFlow.N0ReturnTangent.Q3
