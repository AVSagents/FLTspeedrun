module -- Unified probe API for ShortFLT, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.Series
public import OAI.NumberTheory.Beal.Cone
public import OAI.NumberTheory.Beal.ProbeCalculus.ReadBridge
public import OAI.NumberTheory.Beal.ProbeCalculus.ProbeProducts

/- Use the implementation directly, with the cone laws already established. -/
public section
namespace OAI.NumberTheory.Beal
attribute [scoped instance 1] Cone.costs
end OAI.NumberTheory.Beal
