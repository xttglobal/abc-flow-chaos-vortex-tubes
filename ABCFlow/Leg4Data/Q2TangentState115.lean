/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-259757875827 : ℚ) / 576460752303423488, (259757875861 : ℚ) / 576460752303423488⟩, ⟨(-623557822653 : ℚ) / 1152921504606846976, (623557822647 : ℚ) / 1152921504606846976⟩, ⟨(-434069249815 : ℚ) / 1152921504606846976, (108517312455 : ℚ) / 288230376151711744⟩], ![⟨(-476403164869 : ℚ) / 144115188075855872, (952806329777 : ℚ) / 288230376151711744⟩, ⟨(-2104723691665 : ℚ) / 576460752303423488, (4209447383333 : ℚ) / 1152921504606846976⟩, ⟨(-2855176327341 : ℚ) / 1152921504606846976, (2855176327315 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state115, box115⟩

end ABCFlow.Leg4Tangent.Q2
