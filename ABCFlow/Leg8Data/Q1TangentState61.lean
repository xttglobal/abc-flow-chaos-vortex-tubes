/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-1838085929 : ℚ) / 288230376151711744, (7352343901 : ℚ) / 1152921504606846976⟩, ⟨(-1977724019 : ℚ) / 576460752303423488, (3955448039 : ℚ) / 1152921504606846976⟩, ⟨(-2302620153 : ℚ) / 576460752303423488, (4605240309 : ℚ) / 1152921504606846976⟩], ![⟨(-92848715805 : ℚ) / 576460752303423488, (185697432875 : ℚ) / 1152921504606846976⟩, ⟨(-16742343045 : ℚ) / 576460752303423488, (8371171523 : ℚ) / 288230376151711744⟩, ⟨(-38316120101 : ℚ) / 1152921504606846976, (4789515013 : ℚ) / 144115188075855872⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state61, box61⟩

end ABCFlow.Leg8Tangent.Q1
