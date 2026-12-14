/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-50369865679 : ℚ) / 144115188075855872, (12592466501 : ℚ) / 36028797018963968⟩, ⟨(-111282665201 : ℚ) / 1152921504606846976, (55641332603 : ℚ) / 576460752303423488⟩, ⟨(-72666384467 : ℚ) / 1152921504606846976, (72666384465 : ℚ) / 1152921504606846976⟩], ![⟨(-400612233443 : ℚ) / 144115188075855872, (3204897870299 : ℚ) / 1152921504606846976⟩, ⟨(-424769046159 : ℚ) / 576460752303423488, (849538092295 : ℚ) / 1152921504606846976⟩, ⟨(-554177201339 : ℚ) / 1152921504606846976, (34636075085 : ℚ) / 72057594037927936⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state88, box88⟩

end ABCFlow.Leg7Tangent.Q2
