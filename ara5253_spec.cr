require "spec"
require "../src/ara5253"

describe Ara5253 do
  it "identifies itself in three languages" do
    Ara5253.summary("en").should contain("ARA 5253")
    Ara5253.summary("pt").should contain("ARA 5253")
    Ara5253.summary("es").should contain("ARA 5253")
  end

  it "has ideas in EN, PT and ES" do
    Ara5253::IDEAS.size.should eq(4)
    Ara5253::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5253.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5253::Task.new("a", true), Ara5253::Task.new("b")]
    Ara5253.tasks_done(tasks).should eq(1)
    guests = [Ara5253::Guest.new("Ana", 1, true), Ara5253::Guest.new("Bob", 2)]
    Ara5253.confirmed_count(guests).should eq(1)
    Ara5253.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5253.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5253::Moment.new("20:00", "toast"), Ara5253::Moment.new("19:00", "arrival")]
    Ara5253.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5253.search_ideas("", "en").size.should eq(4)
    Ara5253.privacy_note("en").should contain("device")
    Ara5253.privacy_note("pt").should contain("aparelho")
    Ara5253.privacy_note("es").should contain("dispositivo")
  end
end
