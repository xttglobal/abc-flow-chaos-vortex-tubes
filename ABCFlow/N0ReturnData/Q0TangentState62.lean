/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-8036434309 : ℚ) / 1152921504606846976, (2009108549 : ℚ) / 288230376151711744⟩, ⟨(-1214012985 : ℚ) / 288230376151711744, (2428025971 : ℚ) / 576460752303423488⟩, ⟨(-2826838735 : ℚ) / 576460752303423488, (5653677471 : ℚ) / 1152921504606846976⟩], ![⟨(-193095372159 : ℚ) / 1152921504606846976, (96547686353 : ℚ) / 576460752303423488⟩, ⟨(-21120387465 : ℚ) / 576460752303423488, (10560193733 : ℚ) / 288230376151711744⟩, ⟨(-24250508749 : ℚ) / 576460752303423488, (48501017499 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state62, box62⟩

end ABCFlow.N0ReturnTangent.Q0
