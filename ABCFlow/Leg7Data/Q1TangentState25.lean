/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-857253 : ℚ) / 576460752303423488, (1714487 : ℚ) / 1152921504606846976⟩, ⟨(-683057 : ℚ) / 576460752303423488, (1366089 : ℚ) / 1152921504606846976⟩, ⟨(-271771 : ℚ) / 1152921504606846976, (271771 : ℚ) / 1152921504606846976⟩], ![⟨(-373855223 : ℚ) / 1152921504606846976, (46731903 : ℚ) / 144115188075855872⟩, ⟨(-37147073 : ℚ) / 144115188075855872, (37147073 : ℚ) / 144115188075855872⟩, ⟨(-54100031 : ℚ) / 1152921504606846976, (54100029 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state25, box25⟩

end ABCFlow.Leg7Tangent.Q1
