/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1374425359463 : ℚ) / 576460752303423488, (2748850720053 : ℚ) / 1152921504606846976⟩, ⟨(-210653730169 : ℚ) / 288230376151711744, (842614920691 : ℚ) / 1152921504606846976⟩, ⟨(-281157911539 : ℚ) / 1152921504606846976, (281157911551 : ℚ) / 1152921504606846976⟩], ![⟨(-19372954114271 : ℚ) / 1152921504606846976, (9686477057079 : ℚ) / 576460752303423488⟩, ⟨(-2911025024447 : ℚ) / 576460752303423488, (5822050048911 : ℚ) / 1152921504606846976⟩, ⟨(-477992577415 : ℚ) / 288230376151711744, (1911970309661 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state122, box122⟩

end ABCFlow.Leg2Tangent.Q2
