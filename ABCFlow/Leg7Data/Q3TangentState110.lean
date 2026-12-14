/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-492890413363 : ℚ) / 1152921504606846976, (123222603239 : ℚ) / 288230376151711744⟩, ⟨(-440151730653 : ℚ) / 1152921504606846976, (440151730663 : ℚ) / 1152921504606846976⟩, ⟨(-374571240021 : ℚ) / 1152921504606846976, (374571240025 : ℚ) / 1152921504606846976⟩], ![⟨(-1826827999883 : ℚ) / 576460752303423488, (913414000305 : ℚ) / 288230376151711744⟩, ⟨(-1441188155093 : ℚ) / 576460752303423488, (2882376310159 : ℚ) / 1152921504606846976⟩, ⟨(-2328427575929 : ℚ) / 1152921504606846976, (2328427575963 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state110, box110⟩

end ABCFlow.Leg7Tangent.Q3
