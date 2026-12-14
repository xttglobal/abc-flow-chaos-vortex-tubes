/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-4695233173 : ℚ) / 576460752303423488, (2347616097 : ℚ) / 288230376151711744⟩, ⟨(-3332475243 : ℚ) / 576460752303423488, (3332475239 : ℚ) / 576460752303423488⟩, ⟨(-7023577401 : ℚ) / 1152921504606846976, (7023577405 : ℚ) / 1152921504606846976⟩], ![⟨(-234622423477 : ℚ) / 1152921504606846976, (117311211289 : ℚ) / 576460752303423488⟩, ⟨(-60046221299 : ℚ) / 1152921504606846976, (60046221295 : ℚ) / 1152921504606846976⟩, ⟨(-31344598329 : ℚ) / 576460752303423488, (62689196651 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state64, box64⟩

end ABCFlow.Leg4Tangent.Q0
