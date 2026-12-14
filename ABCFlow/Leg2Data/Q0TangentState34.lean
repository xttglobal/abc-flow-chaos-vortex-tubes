/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-2819823 : ℚ) / 288230376151711744, (11279283 : ℚ) / 1152921504606846976⟩, ⟨(-2678037 : ℚ) / 576460752303423488, (5356057 : ℚ) / 1152921504606846976⟩, ⟨(-1803479 : ℚ) / 1152921504606846976, (1803479 : ℚ) / 1152921504606846976⟩], ![⟨(-1059040279 : ℚ) / 576460752303423488, (1059040285 : ℚ) / 576460752303423488⟩, ⟨(-869679797 : ℚ) / 1152921504606846976, (108709975 : ℚ) / 144115188075855872⟩, ⟨(-194893155 : ℚ) / 1152921504606846976, (48723289 : ℚ) / 288230376151711744⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state34, box34⟩

end ABCFlow.Leg2Tangent.Q0
