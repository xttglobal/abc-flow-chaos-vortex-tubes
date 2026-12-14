/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1164777 : ℚ) / 1152921504606846976, (582383 : ℚ) / 576460752303423488⟩, ⟨(-940049 : ℚ) / 1152921504606846976, (470029 : ℚ) / 576460752303423488⟩, ⟨(-180135 : ℚ) / 1152921504606846976, (180135 : ℚ) / 1152921504606846976⟩], ![⟨(-263962943 : ℚ) / 1152921504606846976, (263962937 : ℚ) / 1152921504606846976⟩, ⟨(-213111501 : ℚ) / 1152921504606846976, (213111493 : ℚ) / 1152921504606846976⟩, ⟨(-37774629 : ℚ) / 1152921504606846976, (37774629 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state23, box23⟩

end ABCFlow.N0ReturnTangent.Q3
