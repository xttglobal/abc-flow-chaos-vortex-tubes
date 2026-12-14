/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-44339909331 : ℚ) / 576460752303423488, (88679819225 : ℚ) / 1152921504606846976⟩, ⟨(-38622648211 : ℚ) / 1152921504606846976, (19311324105 : ℚ) / 576460752303423488⟩, ⟨(-13417370023 : ℚ) / 288230376151711744, (53669480095 : ℚ) / 1152921504606846976⟩], ![⟨(-842063925947 : ℚ) / 1152921504606846976, (3289312213 : ℚ) / 4503599627370496⟩, ⟨(-346157381875 : ℚ) / 1152921504606846976, (173078690937 : ℚ) / 576460752303423488⟩, ⟨(-480041446413 : ℚ) / 1152921504606846976, (480041446413 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state81, box81⟩

end ABCFlow.Leg3Tangent.Q1
