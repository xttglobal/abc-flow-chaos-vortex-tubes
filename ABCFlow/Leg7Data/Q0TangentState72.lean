/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-25470750831 : ℚ) / 1152921504606846976, (25470749389 : ℚ) / 1152921504606846976⟩, ⟨(-20231231581 : ℚ) / 576460752303423488, (40462463141 : ℚ) / 1152921504606846976⟩, ⟨(-31886481783 : ℚ) / 1152921504606846976, (15943240891 : ℚ) / 576460752303423488⟩], ![⟨(-67235923039 : ℚ) / 288230376151711744, (134471846107 : ℚ) / 576460752303423488⟩, ⟨(-311356075307 : ℚ) / 1152921504606846976, (311356075315 : ℚ) / 1152921504606846976⟩, ⟨(-243786553127 : ℚ) / 1152921504606846976, (60946638283 : ℚ) / 288230376151711744⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state72, box72⟩

end ABCFlow.Leg7Tangent.Q0
