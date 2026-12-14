/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-944023 : ℚ) / 1152921504606846976, (118003 : ℚ) / 144115188075855872⟩, ⟨(-762387 : ℚ) / 1152921504606846976, (762403 : ℚ) / 1152921504606846976⟩, ⟨(-73101 : ℚ) / 576460752303423488, (73101 : ℚ) / 576460752303423488⟩], ![⟨(-16387871 : ℚ) / 72057594037927936, (262205929 : ℚ) / 1152921504606846976⟩, ⟨(-211818437 : ℚ) / 1152921504606846976, (52954605 : ℚ) / 288230376151711744⟩, ⟨(-37551761 : ℚ) / 1152921504606846976, (2346985 : ℚ) / 72057594037927936⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state23, box23⟩

end ABCFlow.Leg4Tangent.Q1
