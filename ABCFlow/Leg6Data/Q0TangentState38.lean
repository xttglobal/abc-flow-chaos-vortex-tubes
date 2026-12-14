/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-86668983 : ℚ) / 1152921504606846976, (43334491 : ℚ) / 576460752303423488⟩, ⟨(-8375037 : ℚ) / 144115188075855872, (33500147 : ℚ) / 576460752303423488⟩, ⟨(-44098221 : ℚ) / 1152921504606846976, (22049109 : ℚ) / 576460752303423488⟩], ![⟨(-2435097695 : ℚ) / 1152921504606846976, (2435097679 : ℚ) / 1152921504606846976⟩, ⟨(-490757993 : ℚ) / 288230376151711744, (490757989 : ℚ) / 288230376151711744⟩, ⟨(-339704139 : ℚ) / 288230376151711744, (169852069 : ℚ) / 144115188075855872⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state38, box38⟩

end ABCFlow.Leg6Tangent.Q0
