/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-5572293373 : ℚ) / 576460752303423488, (11144586603 : ℚ) / 1152921504606846976⟩, ⟨(-3463024691 : ℚ) / 288230376151711744, (13852098757 : ℚ) / 1152921504606846976⟩, ⟨(-164021347 : ℚ) / 576460752303423488, (328042693 : ℚ) / 1152921504606846976⟩], ![⟨(-197964759363 : ℚ) / 1152921504606846976, (197964759387 : ℚ) / 1152921504606846976⟩, ⟨(-221479702037 : ℚ) / 1152921504606846976, (221479702017 : ℚ) / 1152921504606846976⟩, ⟨(-5246469631 : ℚ) / 1152921504606846976, (10247011 : ℚ) / 2251799813685248⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state95, box95⟩

end ABCFlow.Leg6Tangent.Q3
