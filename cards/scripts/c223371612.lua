-- Darkest Underworld, Castle Dark
local s,id=GetID()
function s.initial_effect(c)
	--activate
	local e1=Effect.CreateEffect(c)
	e1:SetType(EFFECT_TYPE_ACTIVATE)
	e1:SetCode(EVENT_FREE_CHAIN)
	c:RegisterEffect(e1)
	--Atk up
	local e2=Effect.CreateEffect(c)
	e2:SetType(EFFECT_TYPE_FIELD)
  e2:SetCode(EFFECT_UPDATE_ATTACK)
	e2:SetRange(LOCATION_FZONE)
	e2:SetTargetRange(LOCATION_MZONE,0)
	e2:SetTarget(aux.TargetBoolFunction(Card.IsRace,RACE_FIEND))
	e2:SetValue(500)
	c:RegisterEffect(e2)
  local e2b=e2:Clone()
  e2b:SetTarget(aux.TargetBoolFunction(Card.IsRace,RACE_ZOMBIE))
  c:RegisterEffect(e2b)
  --atk up each turn
  local e3=Effect.CreateEffect(c)
  e3:SetType(EFFECT_TYPE_TRIGGER_F+EFFECT_TYPE_FIELD)
  e3:SetCode(EVENT_PHASE|PHASE_STANDBY)
  e3:SetRange(LOCATION_FZONE)
  e3:SetCountLimit(1)
  e3:SetCondition(s.condition)
  e3:SetOperation(s.op)
  c:RegisterEffect(e3)
end
--atk up each turn
function s.condition(e,tp,eg,ep,ev,re,r,rp)
	return Duel.IsTurnPlayer(tp)
end
function s.filter(c)
	return c:IsFaceup()
end
function s.op(e,tp,eg,ep,ev,re,r,rp)
  local g=Duel.GetMatchingGroup(s.filter,tp,LOCATION_MZONE,0,nil)
	local tc=g:GetFirst()
	while tc do
		local e1=Effect.CreateEffect(e:GetHandler())
		e1:SetType(EFFECT_TYPE_SINGLE)
		e1:SetCode(EFFECT_UPDATE_ATTACK)
		e1:SetReset(RESET_EVENT+RESETS_STANDARD)
		e1:SetValue(200)
		tc:RegisterEffect(e1)
		tc=g:GetNext()
	end
end