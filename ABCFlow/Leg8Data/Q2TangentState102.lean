/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-679241197315 : ℚ) / 1152921504606846976, (679241195081 : ℚ) / 1152921504606846976⟩, ⟨(-208272704401 : ℚ) / 1152921504606846976, (208272704411 : ℚ) / 1152921504606846976⟩, ⟨(-87273639403 : ℚ) / 1152921504606846976, (10909204925 : ℚ) / 144115188075855872⟩], ![⟨(-624230685565 : ℚ) / 144115188075855872, (4993845483709 : ℚ) / 1152921504606846976⟩, ⟨(-1332053874647 : ℚ) / 1152921504606846976, (666026937329 : ℚ) / 576460752303423488⟩, ⟨(-263528418619 : ℚ) / 576460752303423488, (263528418617 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state102, box102⟩

end ABCFlow.Leg8Tangent.Q2
