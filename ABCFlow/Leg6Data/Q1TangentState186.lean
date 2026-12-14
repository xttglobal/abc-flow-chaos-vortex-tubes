/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State186
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box186 : Fin 2 → JetChecker.Box := ![![⟨(-17536165018451 : ℚ) / 1152921504606846976, (8768082511067 : ℚ) / 576460752303423488⟩, ⟨(-2716755157615 : ℚ) / 1152921504606846976, (679188789407 : ℚ) / 288230376151711744⟩, ⟨(-1788948800505 : ℚ) / 1152921504606846976, (1788948800529 : ℚ) / 1152921504606846976⟩], ![⟨(-95795655099351 : ℚ) / 1152921504606846976, (5987228443477 : ℚ) / 72057594037927936⟩, ⟨(-6766042152543 : ℚ) / 576460752303423488, (13532084305089 : ℚ) / 1152921504606846976⟩, ⟨(-4385361725777 : ℚ) / 576460752303423488, (4385361725765 : ℚ) / 576460752303423488⟩]]

def state186 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state186, box186⟩

end ABCFlow.Leg6Tangent.Q1
