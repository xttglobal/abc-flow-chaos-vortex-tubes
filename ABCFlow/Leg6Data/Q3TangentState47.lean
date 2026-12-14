/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-283043285 : ℚ) / 1152921504606846976, (141521629 : ℚ) / 576460752303423488⟩, ⟨(-6281103 : ℚ) / 144115188075855872, (25124417 : ℚ) / 576460752303423488⟩, ⟨(-134631087 : ℚ) / 1152921504606846976, (134631077 : ℚ) / 1152921504606846976⟩], ![⟨(-8496681159 : ℚ) / 1152921504606846976, (8496681165 : ℚ) / 1152921504606846976⟩, ⟨(-379041969 : ℚ) / 288230376151711744, (1516167877 : ℚ) / 1152921504606846976⟩, ⟨(-4179715291 : ℚ) / 1152921504606846976, (130616103 : ℚ) / 36028797018963968⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state47, box47⟩

end ABCFlow.Leg6Tangent.Q3
