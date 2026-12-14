/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State134
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box134 : Fin 2 → JetChecker.Box := ![![⟨(-201770230673 : ℚ) / 576460752303423488, (403540463337 : ℚ) / 1152921504606846976⟩, ⟨(-145098904945 : ℚ) / 1152921504606846976, (72549452583 : ℚ) / 576460752303423488⟩, ⟨(-45631364001 : ℚ) / 576460752303423488, (91262728005 : ℚ) / 1152921504606846976⟩], ![⟨(-2778889443413 : ℚ) / 576460752303423488, (5557778884825 : ℚ) / 1152921504606846976⟩, ⟨(-575396202117 : ℚ) / 576460752303423488, (1150792404091 : ℚ) / 1152921504606846976⟩, ⟨(-286770032183 : ℚ) / 576460752303423488, (286770032181 : ℚ) / 576460752303423488⟩]]

def state134 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state134, box134⟩

end ABCFlow.Leg6Tangent.Q1
