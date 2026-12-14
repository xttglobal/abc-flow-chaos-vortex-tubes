/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-88287920291 : ℚ) / 1152921504606846976, (88287921341 : ℚ) / 1152921504606846976⟩, ⟨(-4905414947 : ℚ) / 144115188075855872, (39243319585 : ℚ) / 1152921504606846976⟩, ⟨(-64653248993 : ℚ) / 1152921504606846976, (2020414031 : ℚ) / 36028797018963968⟩], ![⟨(-770843624151 : ℚ) / 1152921504606846976, (385421811411 : ℚ) / 576460752303423488⟩, ⟨(-321097687871 : ℚ) / 1152921504606846976, (321097687865 : ℚ) / 1152921504606846976⟩, ⟨(-527564576515 : ℚ) / 1152921504606846976, (527564576521 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state81, box81⟩

end ABCFlow.Leg4Tangent.Q1
