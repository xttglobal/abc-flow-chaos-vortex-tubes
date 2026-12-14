/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-831074803 : ℚ) / 576460752303423488, (415537183 : ℚ) / 288230376151711744⟩, ⟨(-594365073 : ℚ) / 1152921504606846976, (74295633 : ℚ) / 144115188075855872⟩, ⟨(-484546059 : ℚ) / 1152921504606846976, (242273029 : ℚ) / 576460752303423488⟩], ![⟨(-83839069303 : ℚ) / 1152921504606846976, (41919534511 : ℚ) / 576460752303423488⟩, ⟨(-3342030295 : ℚ) / 576460752303423488, (3342030291 : ℚ) / 576460752303423488⟩, ⟨(-4958101413 : ℚ) / 1152921504606846976, (4958101415 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state55, box55⟩

end ABCFlow.Leg8Tangent.Q2
