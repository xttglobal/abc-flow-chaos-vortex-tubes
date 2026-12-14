/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-649982939 : ℚ) / 36028797018963968, (20799450973 : ℚ) / 1152921504606846976⟩, ⟨(-15029817147 : ℚ) / 576460752303423488, (7514908569 : ℚ) / 288230376151711744⟩, ⟨(-25801078645 : ℚ) / 1152921504606846976, (25801078643 : ℚ) / 1152921504606846976⟩], ![⟨(-15913978893 : ℚ) / 72057594037927936, (127311831303 : ℚ) / 576460752303423488⟩, ⟨(-116334474399 : ℚ) / 576460752303423488, (232668948805 : ℚ) / 1152921504606846976⟩, ⟨(-198459267071 : ℚ) / 1152921504606846976, (49614816769 : ℚ) / 288230376151711744⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state70, box70⟩

end ABCFlow.Leg7Tangent.Q1
