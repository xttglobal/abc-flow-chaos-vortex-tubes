/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-466879997021 : ℚ) / 1152921504606846976, (233439998597 : ℚ) / 576460752303423488⟩, ⟨(-153132186069 : ℚ) / 576460752303423488, (153132186067 : ℚ) / 576460752303423488⟩, ⟨(-167808736387 : ℚ) / 1152921504606846976, (83904368195 : ℚ) / 576460752303423488⟩], ![⟨(-3363492119793 : ℚ) / 1152921504606846976, (3363492120937 : ℚ) / 1152921504606846976⟩, ⟨(-1908504180927 : ℚ) / 1152921504606846976, (954252090449 : ℚ) / 576460752303423488⟩, ⟨(-988121726973 : ℚ) / 1152921504606846976, (494060863491 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state106, box106⟩

end ABCFlow.Leg8Tangent.Q1
