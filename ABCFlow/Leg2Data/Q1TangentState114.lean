/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-498564256115 : ℚ) / 1152921504606846976, (249282127797 : ℚ) / 576460752303423488⟩, ⟨(-142180639857 : ℚ) / 288230376151711744, (71090319929 : ℚ) / 144115188075855872⟩, ⟨(-360204779573 : ℚ) / 1152921504606846976, (360204779591 : ℚ) / 1152921504606846976⟩], ![⟨(-3702028081137 : ℚ) / 1152921504606846976, (1851014040391 : ℚ) / 576460752303423488⟩, ⟨(-3956221443369 : ℚ) / 1152921504606846976, (1978110721679 : ℚ) / 576460752303423488⟩, ⟨(-1224632494007 : ℚ) / 576460752303423488, (2449264988017 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state114, box114⟩

end ABCFlow.Leg2Tangent.Q1
