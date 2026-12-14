/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-1037413793033 : ℚ) / 1152921504606846976, (1037413791887 : ℚ) / 1152921504606846976⟩, ⟨(-74564665849 : ℚ) / 576460752303423488, (74564665851 : ℚ) / 576460752303423488⟩, ⟨(-100045090433 : ℚ) / 1152921504606846976, (100045090433 : ℚ) / 1152921504606846976⟩], ![⟨(-4064850527621 : ℚ) / 576460752303423488, (8129701059351 : ℚ) / 1152921504606846976⟩, ⟨(-262335951203 : ℚ) / 288230376151711744, (1049343804799 : ℚ) / 1152921504606846976⟩, ⟨(-337388023455 : ℚ) / 576460752303423488, (674776046923 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state100, box100⟩

end ABCFlow.Leg7Tangent.Q3
