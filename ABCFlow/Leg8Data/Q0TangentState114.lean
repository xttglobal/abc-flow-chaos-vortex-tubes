/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-160013101077 : ℚ) / 288230376151711744, (640052404015 : ℚ) / 1152921504606846976⟩, ⟨(-92782654469 : ℚ) / 144115188075855872, (742261235745 : ℚ) / 1152921504606846976⟩, ⟨(-240192586243 : ℚ) / 576460752303423488, (480385172471 : ℚ) / 1152921504606846976⟩], ![⟨(-4086201250521 : ℚ) / 1152921504606846976, (4086201252127 : ℚ) / 1152921504606846976⟩, ⟨(-277555252433 : ℚ) / 72057594037927936, (4440884038937 : ℚ) / 1152921504606846976⟩, ⟨(-702277316699 : ℚ) / 288230376151711744, (2809109266803 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state114, box114⟩

end ABCFlow.Leg8Tangent.Q0
