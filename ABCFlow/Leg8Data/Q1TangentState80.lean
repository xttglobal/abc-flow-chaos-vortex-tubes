/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-26249997225 : ℚ) / 288230376151711744, (26249997241 : ℚ) / 288230376151711744⟩, ⟨(-1462271253 : ℚ) / 36028797018963968, (46792680099 : ℚ) / 1152921504606846976⟩, ⟨(-72890605047 : ℚ) / 1152921504606846976, (9111325631 : ℚ) / 144115188075855872⟩], ![⟨(-200926376289 : ℚ) / 288230376151711744, (803705505591 : ℚ) / 1152921504606846976⟩, ⟨(-169509020285 : ℚ) / 576460752303423488, (21188627535 : ℚ) / 72057594037927936⟩, ⟨(-263414350939 : ℚ) / 576460752303423488, (65853587737 : ℚ) / 144115188075855872⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state80, box80⟩

end ABCFlow.Leg8Tangent.Q1
