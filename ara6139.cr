# ARA 6139 · Curator · Collecting
# Crystal core for the local-first trilingual leisure agent.
# The web interface in index.html mirrors this logic in the browser;
# this module is the tested, language-primary implementation.
# Identifiers derive only from the agent number, never from labels.
module Ara6139
  VERSION = "1.0.0"
  NUMBER  = 6139
  THEME   = {"en" => "Collecting", "pt" => "Colecionismo", "es" => "Coleccionismo"}
  ROLE    = {"en" => "Curator", "pt" => "Curador", "es" => "Curador"}
  FUNC    = {"en" => "Themed collections and rarities", "pt" => "Coleções temáticas e raridades", "es" => "Colecciones temáticas y rarezas"}
  EMOJI   = "🪙"
  IDEAS   = [
      {"en" => "Themed collections and rarities", "pt" => "Coleções temáticas e raridades", "es" => "Colecciones temáticas y rarezas"},
      {"en" => "Collecting: rank favorites with your own criteria", "pt" => "Colecionismo: classifique favoritos com seus próprios critérios", "es" => "Coleccionismo: clasifica favoritos con tus propios criterios"},
      {"en" => "Log what worked and review the day afterwards", "pt" => "Registre o que funcionou e revise o dia depois", "es" => "Registra lo que funcionó y revisa el día después"},
      {"en" => "Pack water, sunscreen, shade and a small first-aid kit", "pt" => "Separe água, protetor solar, sombra e um kit básico de primeiros socorros", "es" => "Prepara agua, protector solar, sombra y un botiquín básico"}
  ]
  LABELS = {
    "en" => {"total" => "Total", "checked" => "checked", "records" => "Records", "moments" => "Moments"},
    "pt" => {"total" => "Total", "checked" => "conferidos", "records" => "Registros", "moments" => "Momentos"},
    "es" => {"total" => "Total", "checked" => "conferidos", "records" => "Registros", "moments" => "Momentos"},
  }
  PRIVACY = {
    "en" => "Travel, location, photo and family data never leave this device; no accounts, no tracking.",
    "pt" => "Dados de viagem, localização, fotos e família nunca saem deste aparelho; sem contas e sem rastreamento.",
    "es" => "Los datos de viaje, ubicación, fotos y familia nunca salen de este dispositivo; sin cuentas y sin rastreo.",
  }

  struct Task
    getter title : String
    property done : Bool
    def initialize(@title : String, @done : Bool = false); end
  end

  struct Record
    getter name : String
    getter group : Int32
    property checked : Bool
    def initialize(@name : String, @group : Int32 = 1, @checked : Bool = false); end
  end

  struct Moment
    getter time : String
    getter note : String
    def initialize(@time : String, @note : String); end
  end

  # --- Leisure bookkeeping (mirrored by index.html) ----------------------
  def self.countdown_days(today : Time, target : Time) : Int32
    ((target - today).total_days).ceil.to_i
  end

  def self.budget_total(amounts : Array(Float64)) : Float64
    amounts.sum.round(2)
  end

  def self.tasks_done(tasks : Array(Task)) : Int32
    tasks.count(&.done)
  end

  def self.checked_count(records : Array(Record)) : Int32
    records.count(&.checked)
  end

  def self.records_in_group(records : Array(Record), group : Int32) : Array(Record)
    records.select { |rec| rec.group == group }
  end

  def self.sorted_moments(moments : Array(Moment)) : Array(Moment)
    moments.sort_by(&.time)
  end

  def self.search_ideas(query : String, lang : String = "en") : Array(String)
    q = query.downcase
    IDEAS.compact_map { |idea| idea[lang] if idea[lang].downcase.includes?(q) }
  end

  def self.summary(lang : String = "en") : String
    "ARA #{NUMBER} · #{ROLE[lang]} · #{THEME[lang]} #{EMOJI}"
  end

  def self.progress(done : Int32, total : Int32) : Float64
    return 0.0 if total <= 0
    (done.to_f / total * 100).round(1)
  end

  def self.retrospective(moments : Array(Moment), lang : String = "en") : String
    sorted = sorted_moments(moments)
    return summary(lang) if sorted.empty?
    "#{summary(lang)} · #{sorted.size} #{LABELS[lang]["moments"]} · #{sorted.first.time} → #{sorted.last.time}"
  end

  # --- Leisure calculations (educational approximations) -----------------
  # Average spend per day for a trip or outing budget.
  def self.budget_per_day(total : Float64, days : Int32) : Float64
    return 0.0 if days <= 0
    (total / days).round(2)
  end

  # Water to carry, in litres: half a litre per hour of activity,
  # plus a quarter litre per hour when it is hotter than 28 °C.
  def self.water_liters(hours : Float64, temperature_c : Float64) : Float64
    rate = temperature_c > 28.0 ? 0.75 : 0.5
    (hours * rate).round(2)
  end

  # Walking time in hours for a trail distance and average pace.
  def self.trail_time_hours(distance_km : Float64, pace_kmh : Float64) : Float64
    return 0.0 if pace_kmh <= 0
    (distance_km / pace_kmh).round(2)
  end

  # Sunscreen reapplications for an outing: one every two hours
  # after the first application, swimming aside.
  def self.sunscreen_reapplications(hours : Float64) : Int32
    return 0 if hours <= 2.0
    (hours / 2.0).floor.to_i
  end

  # Shade and rest breaks: one every 45 minutes of activity.
  def self.shade_breaks(hours : Float64) : Int32
    (hours * 60.0 / 45.0).floor.to_i
  end

  # Picnic servings to prepare for a group.
  def self.servings_needed(people : Int32, servings_per_person : Float64) : Float64
    (people * servings_per_person).round(1)
  end

  # Total packed weight in kilograms from item weights.
  def self.packing_weight(weights_kg : Array(Float64)) : Float64
    weights_kg.sum.round(2)
  end

  # Average score across matches or rounds.
  def self.score_average(scores : Array(Float64)) : Float64
    return 0.0 if scores.empty?
    (scores.sum / scores.size).round(2)
  end

  # Weekly hobby time in minutes from sessions per week.
  def self.hobby_minutes_per_week(sessions : Int32, minutes_each : Int32) : Int32
    sessions * minutes_each
  end

  # Collection completion percentage.
  def self.collection_progress(owned : Int32, wanted_total : Int32) : Float64
    progress(owned, wanted_total)
  end

  # --- Trilingual playbook, notes and FAQ --------------------------------
  PLAYBOOK = {
    "en" => ["Check weather, tides and opening hours before going out", "Set the date and work backwards with a checklist",
             "Pack water, sunscreen, shade and snacks", "Keep documents and bookings in one place on the device",
             "Leave room for rest and surprises", "Log moments and favorites while they are fresh",
             "Review the day and plan the next outing"],
    "pt" => ["Confira tempo, marés e horários antes de sair", "Defina a data e trabalhe de trás para frente com checklist",
             "Separe água, protetor solar, sombra e lanches", "Guarde documentos e reservas num só lugar do aparelho",
             "Deixe espaço para descanso e surpresas", "Registre momentos e favoritos enquanto estão frescos",
             "Revise o dia e planeje o próximo passeio"],
    "es" => ["Revisa clima, mareas y horarios antes de salir", "Define la fecha y trabaja hacia atrás con una lista",
             "Prepara agua, protector solar, sombra y snacks", "Guarda documentos y reservas en un solo lugar del dispositivo",
             "Deja espacio para descanso y sorpresas", "Registra momentos y favoritos mientras están frescos",
             "Revisa el día y planifica la próxima salida"],
  }
  LEISURE_NOTES = {
    "en" => ["Shade and water beat a perfect itinerary", "Check official tide and weather guidance, not just apps",
             "Leave no trace: take photos, leave only footprints", "A short outing done often beats a rare epic one",
             "Pack the night before to start calm", "Agree meeting points before splitting up",
             "Rest is part of the plan, not a failure of it", "Keep location and family data on the device"],
    "pt" => ["Sombra e água vencem roteiro perfeito", "Confira maré e tempo em fontes oficiais, não só em apps",
             "Mínimo impacto: leve fotos, deixe só pegadas", "Passeio curto e frequente vence o épico raro",
             "Arrume tudo na véspera para começar com calma", "Combine pontos de encontro antes de se separar",
             "Descanso faz parte do plano, não é falha dele", "Mantenha localização e dados da família no aparelho"],
    "es" => ["Sombra y agua vencen al itinerario perfecto", "Revisa marea y clima en fuentes oficiales, no solo en apps",
             "Mínimo impacto: lleva fotos, deja solo huellas", "Una salida corta y frecuente vence a la épica rara",
             "Prepara todo la víspera para empezar con calma", "Acuerda puntos de encuentro antes de separarse",
             "El descanso es parte del plan, no una falla", "Mantén ubicación y datos de la familia en el dispositivo"],
  }
  FAQ = {
    "en" => ["Keep travel and family data on the device only", "Start with short, simple outings",
             "Plan around weather, tides and shade", "Pack water and sunscreen first", "Log every outing, even the rainy ones"],
    "pt" => ["Mantenha dados de viagem e família só no aparelho", "Comece com passeios curtos e simples",
             "Planeje em torno de tempo, marés e sombra", "Separe água e protetor solar primeiro", "Registre todo passeio, até os de chuva"],
    "es" => ["Mantén datos de viaje y familia solo en el dispositivo", "Empieza con salidas cortas y simples",
             "Planifica según clima, mareas y sombra", "Prepara agua y protector solar primero", "Registra cada salida, incluso las de lluvia"],
  }

  def self.playbook(lang : String = "en") : Array(String)
    PLAYBOOK[lang]? || PLAYBOOK["en"]
  end

  def self.leisure_notes(lang : String = "en") : Array(String)
    LEISURE_NOTES[lang]? || LEISURE_NOTES["en"]
  end

  def self.faq(lang : String = "en") : Array(String)
    FAQ[lang]? || FAQ["en"]
  end

  def self.privacy_note(lang : String = "en") : String
    PRIVACY[lang]? || PRIVACY["en"]
  end
end
