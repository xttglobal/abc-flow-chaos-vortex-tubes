/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-38721 : ℚ) / 36028797018963968, (1239069 : ℚ) / 1152921504606846976⟩, ⟨(-1000009 : ℚ) / 1152921504606846976, (250001 : ℚ) / 288230376151711744⟩, ⟨(-95993 : ℚ) / 576460752303423488, (191985 : ℚ) / 1152921504606846976⟩], ![⟨(-65973781 : ℚ) / 288230376151711744, (65973785 : ℚ) / 288230376151711744⟩, ⟨(-6658113 : ℚ) / 36028797018963968, (53264907 : ℚ) / 288230376151711744⟩, ⟨(-37882353 : ℚ) / 1152921504606846976, (9470589 : ℚ) / 288230376151711744⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state23, box23⟩

end ABCFlow.Leg8Tangent.Q0
