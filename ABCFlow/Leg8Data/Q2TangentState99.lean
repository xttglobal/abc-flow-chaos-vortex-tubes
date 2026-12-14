/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-824694105577 : ℚ) / 1152921504606846976, (824694102767 : ℚ) / 1152921504606846976⟩, ⟨(-116841967115 : ℚ) / 1152921504606846976, (116841967121 : ℚ) / 1152921504606846976⟩, ⟨(-39575576967 : ℚ) / 576460752303423488, (79151153931 : ℚ) / 1152921504606846976⟩], ![⟨(-6127629796613 : ℚ) / 1152921504606846976, (6127629795591 : ℚ) / 1152921504606846976⟩, ⟨(-777010416219 : ℚ) / 1152921504606846976, (777010416225 : ℚ) / 1152921504606846976⟩, ⟨(-252457918855 : ℚ) / 576460752303423488, (504915837703 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state99, box99⟩

end ABCFlow.Leg8Tangent.Q2
