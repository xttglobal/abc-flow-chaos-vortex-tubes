/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-13325150191 : ℚ) / 1152921504606846976, (6662574771 : ℚ) / 576460752303423488⟩, ⟨(-2379597589 : ℚ) / 288230376151711744, (2379597589 : ℚ) / 288230376151711744⟩, ⟨(-5066680155 : ℚ) / 576460752303423488, (2533340077 : ℚ) / 288230376151711744⟩], ![⟨(-134620027369 : ℚ) / 576460752303423488, (269240057035 : ℚ) / 1152921504606846976⟩, ⟨(-79733860483 : ℚ) / 1152921504606846976, (79733860489 : ℚ) / 1152921504606846976⟩, ⟨(-84080217269 : ℚ) / 1152921504606846976, (10510027159 : ℚ) / 144115188075855872⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state64, box64⟩

end ABCFlow.Leg7Tangent.Q3
