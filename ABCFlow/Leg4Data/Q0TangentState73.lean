/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-19941639281 : ℚ) / 1152921504606846976, (19941638471 : ℚ) / 1152921504606846976⟩, ⟨(-15735456579 : ℚ) / 576460752303423488, (3933864143 : ℚ) / 144115188075855872⟩, ⟨(-24776798017 : ℚ) / 1152921504606846976, (12388399011 : ℚ) / 576460752303423488⟩], ![⟨(-112817190513 : ℚ) / 576460752303423488, (225634380655 : ℚ) / 1152921504606846976⟩, ⟨(-258810999461 : ℚ) / 1152921504606846976, (258810999455 : ℚ) / 1152921504606846976⟩, ⟨(-101211781347 : ℚ) / 576460752303423488, (101211781341 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state73, box73⟩

end ABCFlow.Leg4Tangent.Q0
