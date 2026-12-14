/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-8565 : ℚ) / 288230376151711744, (17129 : ℚ) / 576460752303423488⟩, ⟨(-26669 : ℚ) / 1152921504606846976, (13333 : ℚ) / 576460752303423488⟩, ⟨(-14043 : ℚ) / 576460752303423488, (28085 : ℚ) / 1152921504606846976⟩], ![⟨(-2388259 : ℚ) / 288230376151711744, (9553037 : ℚ) / 1152921504606846976⟩, ⟨(-58403 : ℚ) / 9007199254740992, (58403 : ℚ) / 9007199254740992⟩, ⟨(-492565 : ℚ) / 72057594037927936, (492565 : ℚ) / 72057594037927936⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state5, box5⟩

end ABCFlow.Leg4Tangent.Q2
