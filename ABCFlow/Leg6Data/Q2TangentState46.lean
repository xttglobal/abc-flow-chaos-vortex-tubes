/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-243000963 : ℚ) / 1152921504606846976, (1898445 : ℚ) / 9007199254740992⟩, ⟨(-52115335 : ℚ) / 1152921504606846976, (26057665 : ℚ) / 576460752303423488⟩, ⟨(-61845033 : ℚ) / 576460752303423488, (123690055 : ℚ) / 1152921504606846976⟩], ![⟨(-7268940727 : ℚ) / 1152921504606846976, (7268940729 : ℚ) / 1152921504606846976⟩, ⟨(-392254287 : ℚ) / 288230376151711744, (1569017145 : ℚ) / 1152921504606846976⟩, ⟨(-480160577 : ℚ) / 144115188075855872, (1920642305 : ℚ) / 576460752303423488⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state46, box46⟩

end ABCFlow.Leg6Tangent.Q2
