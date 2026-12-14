/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-911085091 : ℚ) / 1152921504606846976, (455543213 : ℚ) / 576460752303423488⟩, ⟨(-131369351 : ℚ) / 576460752303423488, (32842339 : ℚ) / 144115188075855872⟩, ⟨(-115210259 : ℚ) / 576460752303423488, (230420519 : ℚ) / 1152921504606846976⟩], ![⟨(-34841438305 : ℚ) / 576460752303423488, (34841437451 : ℚ) / 576460752303423488⟩, ⟨(-4018826581 : ℚ) / 1152921504606846976, (2009413285 : ℚ) / 576460752303423488⟩, ⟨(-1508773635 : ℚ) / 576460752303423488, (3017547271 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state54, box54⟩

end ABCFlow.Leg4Tangent.Q1
