/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-1937360419 : ℚ) / 1152921504606846976, (1937360339 : ℚ) / 1152921504606846976⟩, ⟨(-40916873 : ℚ) / 576460752303423488, (81833743 : ℚ) / 1152921504606846976⟩, ⟨(-42582625 : ℚ) / 576460752303423488, (85165241 : ℚ) / 1152921504606846976⟩], ![⟨(-58166676453 : ℚ) / 1152921504606846976, (29083338219 : ℚ) / 576460752303423488⟩, ⟨(-2135849831 : ℚ) / 1152921504606846976, (2135849829 : ℚ) / 1152921504606846976⟩, ⟨(-1121123921 : ℚ) / 576460752303423488, (2242247837 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state60, box60⟩

end ABCFlow.Leg6Tangent.Q2
