/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-3258402053 : ℚ) / 288230376151711744, (13033606747 : ℚ) / 1152921504606846976⟩, ⟨(-3705378435 : ℚ) / 288230376151711744, (3705378433 : ℚ) / 288230376151711744⟩, ⟨(-13571935787 : ℚ) / 1152921504606846976, (6785967895 : ℚ) / 576460752303423488⟩], ![⟨(-222260716347 : ℚ) / 1152921504606846976, (222260715675 : ℚ) / 1152921504606846976⟩, ⟨(-62026710445 : ℚ) / 576460752303423488, (62026710443 : ℚ) / 576460752303423488⟩, ⟨(-14124283661 : ℚ) / 144115188075855872, (112994269281 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state68, box68⟩

end ABCFlow.Leg4Tangent.Q0
