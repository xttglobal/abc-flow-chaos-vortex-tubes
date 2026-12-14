/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-2079459681477 : ℚ) / 576460752303423488, (4158919364187 : ℚ) / 1152921504606846976⟩, ⟨(-308380614885 : ℚ) / 576460752303423488, (308380614897 : ℚ) / 576460752303423488⟩, ⟨(-87762751671 : ℚ) / 576460752303423488, (175525503351 : ℚ) / 1152921504606846976⟩], ![⟨(-31186463740481 : ℚ) / 1152921504606846976, (15593231870951 : ℚ) / 576460752303423488⟩, ⟨(-4531641086709 : ℚ) / 1152921504606846976, (2265820543357 : ℚ) / 576460752303423488⟩, ⟨(-1268778624127 : ℚ) / 1152921504606846976, (317194656033 : ℚ) / 288230376151711744⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state126, box126⟩

end ABCFlow.Leg3Tangent.Q1
