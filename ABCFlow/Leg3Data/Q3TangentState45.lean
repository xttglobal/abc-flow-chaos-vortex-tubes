/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-61367045 : ℚ) / 576460752303423488, (61367099 : ℚ) / 576460752303423488⟩, ⟨(-12613209 : ℚ) / 576460752303423488, (12613213 : ℚ) / 576460752303423488⟩, ⟨(-1196719 : ℚ) / 72057594037927936, (1196719 : ℚ) / 72057594037927936⟩], ![⟨(-15307472493 : ℚ) / 1152921504606846976, (15307472235 : ℚ) / 1152921504606846976⟩, ⟨(-341775471 : ℚ) / 288230376151711744, (683550931 : ℚ) / 576460752303423488⟩, ⟨(-310005493 : ℚ) / 576460752303423488, (77501373 : ℚ) / 144115188075855872⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state45, box45⟩

end ABCFlow.Leg3Tangent.Q3
