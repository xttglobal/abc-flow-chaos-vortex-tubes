/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-984579774799 : ℚ) / 1152921504606846976, (492289886837 : ℚ) / 576460752303423488⟩, ⟨(-28694879273 : ℚ) / 288230376151711744, (114779517099 : ℚ) / 1152921504606846976⟩, ⟨(-83196854933 : ℚ) / 1152921504606846976, (20799213733 : ℚ) / 288230376151711744⟩], ![⟨(-7789093448749 : ℚ) / 1152921504606846976, (973636681599 : ℚ) / 144115188075855872⟩, ⟨(-857931134329 : ℚ) / 1152921504606846976, (428965567157 : ℚ) / 576460752303423488⟩, ⟨(-306364598071 : ℚ) / 576460752303423488, (153182299039 : ℚ) / 288230376151711744⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state96, box96⟩

end ABCFlow.Leg7Tangent.Q3
