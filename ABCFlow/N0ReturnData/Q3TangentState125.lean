/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-2368861783975 : ℚ) / 576460752303423488, (4737723568441 : ℚ) / 1152921504606846976⟩, ⟨(-824922692003 : ℚ) / 1152921504606846976, (412461346001 : ℚ) / 576460752303423488⟩, ⟨(-246701002835 : ℚ) / 1152921504606846976, (123350501415 : ℚ) / 576460752303423488⟩], ![⟨(-30828763412017 : ℚ) / 1152921504606846976, (30828763410507 : ℚ) / 1152921504606846976⟩, ⟨(-2632447615609 : ℚ) / 576460752303423488, (2632447615605 : ℚ) / 576460752303423488⟩, ⟨(-1549851399187 : ℚ) / 1152921504606846976, (1549851399185 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state125, box125⟩

end ABCFlow.N0ReturnTangent.Q3
