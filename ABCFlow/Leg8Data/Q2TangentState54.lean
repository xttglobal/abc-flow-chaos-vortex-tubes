/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-319644059 : ℚ) / 288230376151711744, (1278575479 : ℚ) / 1152921504606846976⟩, ⟨(-206011873 : ℚ) / 576460752303423488, (206011869 : ℚ) / 576460752303423488⟩, ⟨(-173843519 : ℚ) / 576460752303423488, (347687037 : ℚ) / 1152921504606846976⟩], ![⟨(-71110823205 : ℚ) / 1152921504606846976, (35555411481 : ℚ) / 576460752303423488⟩, ⟨(-5058546085 : ℚ) / 1152921504606846976, (1264636519 : ℚ) / 288230376151711744⟩, ⟨(-468935509 : ℚ) / 144115188075855872, (3751484075 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state54, box54⟩

end ABCFlow.Leg8Tangent.Q2
