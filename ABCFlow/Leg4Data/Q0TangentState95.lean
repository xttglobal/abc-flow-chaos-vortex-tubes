/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-316645590457 : ℚ) / 576460752303423488, (316645588939 : ℚ) / 576460752303423488⟩, ⟨(-10203466857 : ℚ) / 144115188075855872, (81627734841 : ℚ) / 1152921504606846976⟩, ⟨(-13470558403 : ℚ) / 288230376151711744, (26941116811 : ℚ) / 576460752303423488⟩], ![⟨(-2695798390451 : ℚ) / 576460752303423488, (2695798389675 : ℚ) / 576460752303423488⟩, ⟨(-657155570331 : ℚ) / 1152921504606846976, (657155570367 : ℚ) / 1152921504606846976⟩, ⟨(-430044295287 : ℚ) / 1152921504606846976, (215022147631 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state95, box95⟩

end ABCFlow.Leg4Tangent.Q0
