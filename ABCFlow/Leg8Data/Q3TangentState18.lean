/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-137723 : ℚ) / 288230376151711744, (275443 : ℚ) / 576460752303423488⟩, ⟨(-215385 : ℚ) / 576460752303423488, (215387 : ℚ) / 576460752303423488⟩, ⟨(-115065 : ℚ) / 1152921504606846976, (115065 : ℚ) / 1152921504606846976⟩], ![⟨(-120694729 : ℚ) / 1152921504606846976, (120694727 : ℚ) / 1152921504606846976⟩, ⟨(-94425661 : ℚ) / 1152921504606846976, (47212831 : ℚ) / 576460752303423488⟩, ⟨(-12392803 : ℚ) / 576460752303423488, (6196401 : ℚ) / 288230376151711744⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state18, box18⟩

end ABCFlow.Leg8Tangent.Q3
