/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State187
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box187 : Fin 2 → JetChecker.Box := ![![⟨(-4974665323081 : ℚ) / 288230376151711744, (19898661296469 : ℚ) / 1152921504606846976⟩, ⟨(-1332248648635 : ℚ) / 576460752303423488, (2664497297281 : ℚ) / 1152921504606846976⟩, ⟨(-839757652959 : ℚ) / 576460752303423488, (1679515305939 : ℚ) / 1152921504606846976⟩], ![⟨(-108614139979511 : ℚ) / 1152921504606846976, (108614139975327 : ℚ) / 1152921504606846976⟩, ⟨(-1657565719499 : ℚ) / 144115188075855872, (13260525755995 : ℚ) / 1152921504606846976⟩, ⟨(-8228269033009 : ℚ) / 1152921504606846976, (8228269032987 : ℚ) / 1152921504606846976⟩]]

def state187 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state187, box187⟩

end ABCFlow.Leg6Tangent.Q1
