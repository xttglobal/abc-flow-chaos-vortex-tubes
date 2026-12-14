/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State187
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box187 : Fin 2 → JetChecker.Box := ![![⟨(-19994538537533 : ℚ) / 1152921504606846976, (9997269267823 : ℚ) / 576460752303423488⟩, ⟨(-2687266737555 : ℚ) / 1152921504606846976, (671816684383 : ℚ) / 288230376151711744⟩, ⟨(-846389540761 : ℚ) / 576460752303423488, (846389540771 : ℚ) / 576460752303423488⟩], ![⟨(-109431569224775 : ℚ) / 1152921504606846976, (109431569224367 : ℚ) / 1152921504606846976⟩, ⟨(-3353808201577 : ℚ) / 288230376151711744, (13415232806305 : ℚ) / 1152921504606846976⟩, ⟨(-4159631380485 : ℚ) / 576460752303423488, (8319262760965 : ℚ) / 1152921504606846976⟩]]

def state187 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state187, box187⟩

end ABCFlow.Leg6Tangent.Q3
