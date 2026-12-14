/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-1388343711 : ℚ) / 36028797018963968, (44426998813 : ℚ) / 1152921504606846976⟩, ⟨(-42430144631 : ℚ) / 1152921504606846976, (21215072317 : ℚ) / 576460752303423488⟩, ⟨(-40805866173 : ℚ) / 1152921504606846976, (40805866173 : ℚ) / 1152921504606846976⟩], ![⟨(-363962587349 : ℚ) / 1152921504606846976, (363962587767 : ℚ) / 1152921504606846976⟩, ⟨(-154348089461 : ℚ) / 576460752303423488, (308696178921 : ℚ) / 1152921504606846976⟩, ⟨(-147609790911 : ℚ) / 576460752303423488, (295219581833 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state75, box75⟩

end ABCFlow.Leg8Tangent.Q1
