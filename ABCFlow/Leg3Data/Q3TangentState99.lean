/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-587567503505 : ℚ) / 1152921504606846976, (587567505077 : ℚ) / 1152921504606846976⟩, ⟨(-81076830465 : ℚ) / 1152921504606846976, (40538415237 : ℚ) / 576460752303423488⟩, ⟨(-55003482715 : ℚ) / 1152921504606846976, (27501741353 : ℚ) / 576460752303423488⟩], ![⟨(-2718248048467 : ℚ) / 576460752303423488, (2718248046443 : ℚ) / 576460752303423488⟩, ⟨(-669490364525 : ℚ) / 1152921504606846976, (334745182269 : ℚ) / 576460752303423488⟩, ⟨(-436099619529 : ℚ) / 1152921504606846976, (436099619515 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state99, box99⟩

end ABCFlow.Leg3Tangent.Q3
