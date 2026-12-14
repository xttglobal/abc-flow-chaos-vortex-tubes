/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-7242133321 : ℚ) / 1152921504606846976, (7242133311 : ℚ) / 1152921504606846976⟩, ⟨(-8742536353 : ℚ) / 1152921504606846976, (4371268215 : ℚ) / 576460752303423488⟩, ⟨(-527966175 : ℚ) / 1152921504606846976, (263983085 : ℚ) / 576460752303423488⟩], ![⟨(-16661084971 : ℚ) / 144115188075855872, (133288679653 : ℚ) / 1152921504606846976⟩, ⟨(-69886043809 : ℚ) / 576460752303423488, (69886043783 : ℚ) / 576460752303423488⟩, ⟨(-8482837767 : ℚ) / 1152921504606846976, (2120709443 : ℚ) / 288230376151711744⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state91, box91⟩

end ABCFlow.Leg6Tangent.Q1
