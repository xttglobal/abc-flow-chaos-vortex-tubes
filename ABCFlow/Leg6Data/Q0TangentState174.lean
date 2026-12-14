/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State174
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box174 : Fin 2 → JetChecker.Box := ![![⟨(-942005879855 : ℚ) / 576460752303423488, (942005881025 : ℚ) / 576460752303423488⟩, ⟨(-823084479707 : ℚ) / 576460752303423488, (1646168959495 : ℚ) / 1152921504606846976⟩, ⟨(-249582377695 : ℚ) / 144115188075855872, (499164755397 : ℚ) / 288230376151711744⟩], ![⟨(-14341376202457 : ℚ) / 1152921504606846976, (14341376202049 : ℚ) / 1152921504606846976⟩, ⟨(-8489304807097 : ℚ) / 1152921504606846976, (4244652403545 : ℚ) / 576460752303423488⟩, ⟨(-9801192394481 : ℚ) / 1152921504606846976, (4900596197239 : ℚ) / 576460752303423488⟩]]

def state174 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state174, box174⟩

end ABCFlow.Leg6Tangent.Q0
