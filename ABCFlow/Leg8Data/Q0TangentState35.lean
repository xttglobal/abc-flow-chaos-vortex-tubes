/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-8233419 : ℚ) / 576460752303423488, (16466823 : ℚ) / 1152921504606846976⟩, ⟨(-7138923 : ℚ) / 1152921504606846976, (7138915 : ℚ) / 1152921504606846976⟩, ⟨(-2602721 : ℚ) / 1152921504606846976, (2602723 : ℚ) / 1152921504606846976⟩], ![⟨(-2599048273 : ℚ) / 1152921504606846976, (162440523 : ℚ) / 72057594037927936⟩, ⟨(-236277351 : ℚ) / 288230376151711744, (945109427 : ℚ) / 1152921504606846976⟩, ⟨(-56084223 : ℚ) / 288230376151711744, (224336891 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state35, box35⟩

end ABCFlow.Leg8Tangent.Q0
