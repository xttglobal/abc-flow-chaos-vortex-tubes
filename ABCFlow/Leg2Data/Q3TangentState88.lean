/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-289101839513 : ℚ) / 1152921504606846976, (144550919763 : ℚ) / 576460752303423488⟩, ⟨(-34573673603 : ℚ) / 576460752303423488, (34573673601 : ℚ) / 576460752303423488⟩, ⟨(-43453573569 : ℚ) / 1152921504606846976, (43453573571 : ℚ) / 1152921504606846976⟩], ![⟨(-2541157741349 : ℚ) / 1152921504606846976, (2541157739979 : ℚ) / 1152921504606846976⟩, ⟨(-290191942521 : ℚ) / 576460752303423488, (580383885053 : ℚ) / 1152921504606846976⟩, ⟨(-5690785733 : ℚ) / 18014398509481984, (364210286905 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state88, box88⟩

end ABCFlow.Leg2Tangent.Q3
