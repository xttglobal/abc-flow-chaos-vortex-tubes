/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-17902969811 : ℚ) / 1152921504606846976, (17902969273 : ℚ) / 1152921504606846976⟩, ⟨(-9448370405 : ℚ) / 576460752303423488, (18896740811 : ℚ) / 1152921504606846976⟩, ⟨(-7891784515 : ℚ) / 576460752303423488, (15783569027 : ℚ) / 1152921504606846976⟩], ![⟨(-273525295873 : ℚ) / 1152921504606846976, (273525297775 : ℚ) / 1152921504606846976⟩, ⟨(-18684159091 : ℚ) / 144115188075855872, (149473272733 : ℚ) / 1152921504606846976⟩, ⟨(-3882406451 : ℚ) / 36028797018963968, (124237006435 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state67, box67⟩

end ABCFlow.Leg7Tangent.Q3
