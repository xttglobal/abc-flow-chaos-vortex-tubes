/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-89006072533 : ℚ) / 1152921504606846976, (89006071687 : ℚ) / 1152921504606846976⟩, ⟨(-19391406801 : ℚ) / 576460752303423488, (38782813593 : ℚ) / 1152921504606846976⟩, ⟨(-53945475205 : ℚ) / 1152921504606846976, (53945475209 : ℚ) / 1152921504606846976⟩], ![⟨(-423000924821 : ℚ) / 576460752303423488, (423000924865 : ℚ) / 576460752303423488⟩, ⟨(-348022433249 : ℚ) / 1152921504606846976, (43502804155 : ℚ) / 144115188075855872⟩, ⟨(-241553973439 : ℚ) / 576460752303423488, (483107946883 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state81, box81⟩

end ABCFlow.Leg3Tangent.Q2
