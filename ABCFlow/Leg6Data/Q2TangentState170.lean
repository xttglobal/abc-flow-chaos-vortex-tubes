/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State170
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box170 : Fin 2 → JetChecker.Box := ![![⟨(-1727021519515 : ℚ) / 1152921504606846976, (1727021523789 : ℚ) / 1152921504606846976⟩, ⟨(-145522574541 : ℚ) / 144115188075855872, (582090298203 : ℚ) / 576460752303423488⟩, ⟨(-931829551021 : ℚ) / 1152921504606846976, (931829550999 : ℚ) / 1152921504606846976⟩], ![⟨(-7903041441605 : ℚ) / 576460752303423488, (3951520721449 : ℚ) / 288230376151711744⟩, ⟨(-6186836171279 : ℚ) / 1152921504606846976, (6186836171331 : ℚ) / 1152921504606846976⟩, ⟨(-2296848078515 : ℚ) / 576460752303423488, (4593696157027 : ℚ) / 1152921504606846976⟩]]

def state170 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state170, box170⟩

end ABCFlow.Leg6Tangent.Q2
