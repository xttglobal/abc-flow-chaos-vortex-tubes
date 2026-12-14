/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-2205986771 : ℚ) / 144115188075855872, (17647891615 : ℚ) / 1152921504606846976⟩, ⟨(-1165369631 : ℚ) / 72057594037927936, (18645914081 : ℚ) / 1152921504606846976⟩, ⟨(-15607595479 : ℚ) / 1152921504606846976, (7803797739 : ℚ) / 576460752303423488⟩], ![⟨(-67435073515 : ℚ) / 288230376151711744, (269740294161 : ℚ) / 1152921504606846976⟩, ⟨(-73438748127 : ℚ) / 576460752303423488, (146877496259 : ℚ) / 1152921504606846976⟩, ⟨(-7645844121 : ℚ) / 72057594037927936, (61166752969 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state67, box67⟩

end ABCFlow.Leg7Tangent.Q0
