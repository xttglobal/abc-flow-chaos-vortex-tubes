/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-2102606875 : ℚ) / 144115188075855872, (16820854761 : ℚ) / 1152921504606846976⟩, ⟨(-12735750171 : ℚ) / 576460752303423488, (25471500335 : ℚ) / 1152921504606846976⟩, ⟨(-9837149147 : ℚ) / 576460752303423488, (19674298299 : ℚ) / 1152921504606846976⟩], ![⟨(-50696151747 : ℚ) / 288230376151711744, (202784607811 : ℚ) / 1152921504606846976⟩, ⟨(-229700880381 : ℚ) / 1152921504606846976, (14356305025 : ℚ) / 72057594037927936⟩, ⟨(-88114806943 : ℚ) / 576460752303423488, (88114806943 : ℚ) / 576460752303423488⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state72, box72⟩

end ABCFlow.Leg3Tangent.Q0
