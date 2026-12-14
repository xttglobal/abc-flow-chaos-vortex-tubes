/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-2344470177 : ℚ) / 576460752303423488, (4688940255 : ℚ) / 1152921504606846976⟩, ⟨(-3301441759 : ℚ) / 1152921504606846976, (1650720881 : ℚ) / 576460752303423488⟩, ⟨(-1540441085 : ℚ) / 1152921504606846976, (1540441087 : ℚ) / 1152921504606846976⟩], ![⟨(-44753089859 : ℚ) / 576460752303423488, (44753089873 : ℚ) / 576460752303423488⟩, ⟨(-52696362341 : ℚ) / 1152921504606846976, (1646761323 : ℚ) / 36028797018963968⟩, ⟨(-24609660941 : ℚ) / 1152921504606846976, (24609660943 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state83, box83⟩

end ABCFlow.Leg6Tangent.Q3
