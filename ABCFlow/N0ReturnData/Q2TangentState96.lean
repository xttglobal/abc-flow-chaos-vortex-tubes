/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-718297379963 : ℚ) / 1152921504606846976, (22446792993 : ℚ) / 36028797018963968⟩, ⟨(-83517871023 : ℚ) / 1152921504606846976, (5219866939 : ℚ) / 72057594037927936⟩, ⟨(-31127981597 : ℚ) / 576460752303423488, (62255963193 : ℚ) / 1152921504606846976⟩], ![⟨(-2885901776035 : ℚ) / 576460752303423488, (2885901776819 : ℚ) / 576460752303423488⟩, ⟨(-624249349399 : ℚ) / 1152921504606846976, (624249349397 : ℚ) / 1152921504606846976⟩, ⟨(-457030660937 : ℚ) / 1152921504606846976, (457030660937 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state96, box96⟩

end ABCFlow.N0ReturnTangent.Q2
