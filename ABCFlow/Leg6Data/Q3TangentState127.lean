/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-677528382267 : ℚ) / 1152921504606846976, (677528380547 : ℚ) / 1152921504606846976⟩, ⟨(-63265462275 : ℚ) / 1152921504606846976, (63265462273 : ℚ) / 1152921504606846976⟩, ⟨(-20491260195 : ℚ) / 576460752303423488, (40982520389 : ℚ) / 1152921504606846976⟩], ![⟨(-10571282826123 : ℚ) / 1152921504606846976, (10571282825669 : ℚ) / 1152921504606846976⟩, ⟨(-274448412909 : ℚ) / 576460752303423488, (274448412897 : ℚ) / 576460752303423488⟩, ⟨(-261495292719 : ℚ) / 1152921504606846976, (130747646359 : ℚ) / 576460752303423488⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state127, box127⟩

end ABCFlow.Leg6Tangent.Q3
