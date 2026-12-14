/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-18910799385 : ℚ) / 1152921504606846976, (18910800203 : ℚ) / 1152921504606846976⟩, ⟨(-28400257847 : ℚ) / 1152921504606846976, (14200128923 : ℚ) / 576460752303423488⟩, ⟨(-10934374807 : ℚ) / 576460752303423488, (21868749617 : ℚ) / 1152921504606846976⟩], ![⟨(-210322130869 : ℚ) / 1152921504606846976, (105161065415 : ℚ) / 576460752303423488⟩, ⟨(-240588439879 : ℚ) / 1152921504606846976, (30073554985 : ℚ) / 144115188075855872⟩, ⟨(-11502768375 : ℚ) / 72057594037927936, (46011073499 : ℚ) / 288230376151711744⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state72, box72⟩

end ABCFlow.Leg2Tangent.Q2
