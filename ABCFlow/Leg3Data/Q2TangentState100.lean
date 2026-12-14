/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-558158630613 : ℚ) / 1152921504606846976, (279079313439 : ℚ) / 576460752303423488⟩, ⟨(-47649966929 : ℚ) / 576460752303423488, (47649966925 : ℚ) / 576460752303423488⟩, ⟨(-55891912331 : ℚ) / 1152921504606846976, (55891912331 : ℚ) / 1152921504606846976⟩], ![⟨(-1285487318707 : ℚ) / 288230376151711744, (2570974637615 : ℚ) / 576460752303423488⟩, ⟨(-48370466889 : ℚ) / 72057594037927936, (773927470219 : ℚ) / 1152921504606846976⟩, ⟨(-432311015371 : ℚ) / 1152921504606846976, (432311015371 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state100, box100⟩

end ABCFlow.Leg3Tangent.Q2
