/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-21183 : ℚ) / 576460752303423488, (42367 : ℚ) / 1152921504606846976⟩, ⟨(-8337 : ℚ) / 288230376151711744, (16673 : ℚ) / 576460752303423488⟩, ⟨(-2191 : ℚ) / 72057594037927936, (35057 : ℚ) / 1152921504606846976⟩], ![⟨(-4704071 : ℚ) / 576460752303423488, (9408141 : ℚ) / 1152921504606846976⟩, ⟨(-7438977 : ℚ) / 1152921504606846976, (7438979 : ℚ) / 1152921504606846976⟩, ⟨(-7827439 : ℚ) / 1152921504606846976, (489215 : ℚ) / 72057594037927936⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state5, box5⟩

end ABCFlow.Leg7Tangent.Q0
