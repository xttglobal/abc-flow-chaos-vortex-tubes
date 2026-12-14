/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-85846981 : ℚ) / 1152921504606846976, (42923437 : ℚ) / 576460752303423488⟩, ⟨(-9629565 : ℚ) / 576460752303423488, (19259121 : ℚ) / 1152921504606846976⟩, ⟨(-6502539 : ℚ) / 576460752303423488, (13005079 : ℚ) / 1152921504606846976⟩], ![⟨(-10919696933 : ℚ) / 1152921504606846976, (10919696857 : ℚ) / 1152921504606846976⟩, ⟨(-637550221 : ℚ) / 576460752303423488, (1275100437 : ℚ) / 1152921504606846976⟩, ⟨(-503769319 : ℚ) / 1152921504606846976, (62971165 : ℚ) / 144115188075855872⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state43, box43⟩

end ABCFlow.Leg2Tangent.Q1
