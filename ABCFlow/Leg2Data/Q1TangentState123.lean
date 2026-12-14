/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-786533317279 : ℚ) / 288230376151711744, (1573066634125 : ℚ) / 576460752303423488⟩, ⟨(-99434412517 : ℚ) / 144115188075855872, (795475300153 : ℚ) / 1152921504606846976⟩, ⟨(-128853477163 : ℚ) / 576460752303423488, (64426738585 : ℚ) / 288230376151711744⟩], ![⟨(-1382851241877 : ℚ) / 72057594037927936, (11062809934747 : ℚ) / 576460752303423488⟩, ⟨(-2742675881043 : ℚ) / 576460752303423488, (5485351762077 : ℚ) / 1152921504606846976⟩, ⟨(-1749019835819 : ℚ) / 1152921504606846976, (437254958955 : ℚ) / 288230376151711744⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state123, box123⟩

end ABCFlow.Leg2Tangent.Q1
