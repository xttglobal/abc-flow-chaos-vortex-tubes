/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-112607486831 : ℚ) / 1152921504606846976, (56303742909 : ℚ) / 576460752303423488⟩, ⟨(-55132474885 : ℚ) / 1152921504606846976, (27566237437 : ℚ) / 576460752303423488⟩, ⟨(-83717385991 : ℚ) / 1152921504606846976, (83717385985 : ℚ) / 1152921504606846976⟩], ![⟨(-910946753903 : ℚ) / 1152921504606846976, (910946753957 : ℚ) / 1152921504606846976⟩, ⟨(-105317019961 : ℚ) / 288230376151711744, (210634039923 : ℚ) / 576460752303423488⟩, ⟨(-318874254471 : ℚ) / 576460752303423488, (637748508957 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state80, box80⟩

end ABCFlow.Leg7Tangent.Q0
