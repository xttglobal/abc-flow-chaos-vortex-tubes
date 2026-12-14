/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-358460978951 : ℚ) / 1152921504606846976, (358460977961 : ℚ) / 1152921504606846976⟩, ⟨(-448760420065 : ℚ) / 1152921504606846976, (448760420057 : ℚ) / 1152921504606846976⟩, ⟨(-330897504551 : ℚ) / 1152921504606846976, (330897504557 : ℚ) / 1152921504606846976⟩], ![⟨(-2916159912805 : ℚ) / 1152921504606846976, (1458079956457 : ℚ) / 576460752303423488⟩, ⟨(-837796774351 : ℚ) / 288230376151711744, (3351187097397 : ℚ) / 1152921504606846976⟩, ⟨(-2404681588495 : ℚ) / 1152921504606846976, (2404681588495 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state113, box113⟩

end ABCFlow.Leg3Tangent.Q2
