/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-524087906469 : ℚ) / 1152921504606846976, (524087901373 : ℚ) / 1152921504606846976⟩, ⟨(-110661793619 : ℚ) / 1152921504606846976, (55330896811 : ℚ) / 576460752303423488⟩, ⟨(-32398446433 : ℚ) / 576460752303423488, (32398446429 : ℚ) / 576460752303423488⟩], ![⟨(-2078013059011 : ℚ) / 576460752303423488, (4156026118573 : ℚ) / 1152921504606846976⟩, ⟨(-842499429955 : ℚ) / 1152921504606846976, (842499429949 : ℚ) / 1152921504606846976⟩, ⟨(-30769472281 : ℚ) / 72057594037927936, (246155778251 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state90, box90⟩

end ABCFlow.Leg7Tangent.Q1
