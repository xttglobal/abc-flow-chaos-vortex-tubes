/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-3363057806853 : ℚ) / 576460752303423488, (6726115613107 : ℚ) / 1152921504606846976⟩, ⟨(-149060478079 : ℚ) / 144115188075855872, (1192483824645 : ℚ) / 1152921504606846976⟩, ⟨(-401136169675 : ℚ) / 1152921504606846976, (25071010605 : ℚ) / 72057594037927936⟩], ![⟨(-21534745943241 : ℚ) / 576460752303423488, (5383686486011 : ℚ) / 144115188075855872⟩, ⟨(-7493399041949 : ℚ) / 1152921504606846976, (3746699521005 : ℚ) / 576460752303423488⟩, ⟨(-2482748856387 : ℚ) / 1152921504606846976, (310343607053 : ℚ) / 144115188075855872⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state126, box126⟩

end ABCFlow.Leg7Tangent.Q3
