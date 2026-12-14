/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-4339781987 : ℚ) / 1152921504606846976, (4339781973 : ℚ) / 1152921504606846976⟩, ⟨(-172585279 : ℚ) / 72057594037927936, (2761364481 : ℚ) / 1152921504606846976⟩, ⟨(-1543043347 : ℚ) / 1152921504606846976, (1543043329 : ℚ) / 1152921504606846976⟩], ![⟨(-84009341545 : ℚ) / 1152921504606846976, (42004670727 : ℚ) / 576460752303423488⟩, ⟨(-1376812965 : ℚ) / 36028797018963968, (11014503719 : ℚ) / 288230376151711744⟩, ⟨(-24639139359 : ℚ) / 1152921504606846976, (1539946211 : ℚ) / 72057594037927936⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state82, box82⟩

end ABCFlow.Leg6Tangent.Q1
