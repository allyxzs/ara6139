require "spec"
require "../src/ara6139"

describe Ara6139 do
  it "identifies itself in three languages" do
    Ara6139.summary("en").should contain("ARA 6139")
    Ara6139.summary("pt").should contain("ARA 6139")
    Ara6139.summary("es").should contain("ARA 6139")
    Ara6139::FUNC["en"].empty?.should be_false
    Ara6139::FUNC["pt"].empty?.should be_false
    Ara6139::FUNC["es"].empty?.should be_false
  end

  it "has ideas in EN, PT and ES" do
    Ara6139::IDEAS.size.should eq(4)
    Ara6139::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and records" do
    Ara6139.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara6139::Task.new("a", true), Ara6139::Task.new("b")]
    Ara6139.tasks_done(tasks).should eq(1)
    records = [Ara6139::Record.new("kit", 1, true), Ara6139::Record.new("docs", 2)]
    Ara6139.checked_count(records).should eq(1)
    Ara6139.records_in_group(records, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 30)
    Ara6139.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara6139::Moment.new("17:30", "sunset"), Ara6139::Moment.new("09:00", "start")]
    Ara6139.sorted_moments(moments).first.note.should eq("start")
  end

  it "does leisure math" do
    Ara6139.budget_per_day(700.0, 7).should eq(100.0)
    Ara6139.budget_per_day(700.0, 0).should eq(0.0)
    Ara6139.water_liters(2.0, 25.0).should eq(1.0)
    Ara6139.water_liters(2.0, 31.0).should eq(1.5)
    Ara6139.trail_time_hours(9.0, 3.0).should eq(3.0)
    Ara6139.sunscreen_reapplications(5.0).should eq(2)
    Ara6139.sunscreen_reapplications(1.5).should eq(0)
    Ara6139.shade_breaks(3.0).should eq(4)
    Ara6139.servings_needed(6, 1.5).should eq(9.0)
    Ara6139.packing_weight([2.5, 1.25]).should eq(3.75)
    Ara6139.score_average([10.0, 8.0]).should eq(9.0)
    Ara6139.hobby_minutes_per_week(3, 40).should eq(120)
    Ara6139.collection_progress(18, 24).should eq(75.0)
  end

  it "states privacy in three languages" do
    Ara6139.privacy_note("en").should contain("never leave")
    Ara6139.privacy_note("pt").should contain("nunca saem")
    Ara6139.privacy_note("es").should contain("nunca salen")
    Ara6139.search_ideas("", "en").size.should eq(4)
    Ara6139.playbook("pt").size.should eq(7)
    Ara6139.leisure_notes("es").size.should eq(8)
  end
end
