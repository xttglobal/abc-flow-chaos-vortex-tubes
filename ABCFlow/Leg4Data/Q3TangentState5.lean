/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-34257 : ℚ) / 1152921504606846976, (34259 : ℚ) / 1152921504606846976⟩, ⟨(-26669 : ℚ) / 1152921504606846976, (13333 : ℚ) / 576460752303423488⟩, ⟨(-3511 : ℚ) / 144115188075855872, (28087 : ℚ) / 1152921504606846976⟩], ![⟨(-4776085 : ℚ) / 576460752303423488, (4776085 : ℚ) / 576460752303423488⟩, ⟨(-3737769 : ℚ) / 576460752303423488, (3737769 : ℚ) / 576460752303423488⟩, ⟨(-7880885 : ℚ) / 1152921504606846976, (3940443 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state5, box5⟩

end ABCFlow.Leg4Tangent.Q3
