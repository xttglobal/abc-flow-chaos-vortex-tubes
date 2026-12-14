/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-396600380135 : ℚ) / 1152921504606846976, (396600378603 : ℚ) / 1152921504606846976⟩, ⟨(-284050930557 : ℚ) / 1152921504606846976, (142025465269 : ℚ) / 576460752303423488⟩, ⟨(-196237310445 : ℚ) / 1152921504606846976, (98118655231 : ℚ) / 576460752303423488⟩], ![⟨(-802245217257 : ℚ) / 288230376151711744, (802245217061 : ℚ) / 288230376151711744⟩, ⟨(-247212808185 : ℚ) / 144115188075855872, (988851232767 : ℚ) / 576460752303423488⟩, ⟨(-20151797437 : ℚ) / 18014398509481984, (644857517969 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state109, box109⟩

end ABCFlow.Leg4Tangent.Q0
