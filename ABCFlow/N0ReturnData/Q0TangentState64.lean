/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-10647665705 : ℚ) / 1152921504606846976, (10647665599 : ℚ) / 1152921504606846976⟩, ⟨(-9000961493 : ℚ) / 1152921504606846976, (9000961495 : ℚ) / 1152921504606846976⟩, ⟨(-4254809451 : ℚ) / 576460752303423488, (8509618901 : ℚ) / 1152921504606846976⟩], ![⟨(-205197782763 : ℚ) / 1152921504606846976, (102598891639 : ℚ) / 576460752303423488⟩, ⟨(-37028523027 : ℚ) / 576460752303423488, (74057046055 : ℚ) / 1152921504606846976⟩, ⟨(-69596920725 : ℚ) / 1152921504606846976, (34798460363 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state64, box64⟩

end ABCFlow.N0ReturnTangent.Q0
