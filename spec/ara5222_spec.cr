require "spec"
require "../src/ara5222"

describe Ara5222 do
  it "identifies itself in three languages" do
    Ara5222.summary("en").should contain("ARA 5222")
    Ara5222.summary("pt").should contain("ARA 5222")
    Ara5222.summary("es").should contain("ARA 5222")
  end

  it "has ideas in EN, PT and ES" do
    Ara5222::IDEAS.size.should eq(4)
    Ara5222::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5222.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5222::Task.new("a", true), Ara5222::Task.new("b")]
    Ara5222.tasks_done(tasks).should eq(1)
    guests = [Ara5222::Guest.new("Ana", 1, true), Ara5222::Guest.new("Bob", 2)]
    Ara5222.confirmed_count(guests).should eq(1)
    Ara5222.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5222.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5222::Moment.new("20:00", "toast"), Ara5222::Moment.new("19:00", "arrival")]
    Ara5222.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5222.search_ideas("", "en").size.should eq(4)
    Ara5222.privacy_note("en").should contain("device")
    Ara5222.privacy_note("pt").should contain("aparelho")
    Ara5222.privacy_note("es").should contain("dispositivo")
  end
end
