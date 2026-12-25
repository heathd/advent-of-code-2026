require "day2/day2"

RSpec.describe Day2 do
  subject(:day2) { described_class.new(0) }

  describe "#move" do
    context "at position 0 (starting position Roygbv)" do
      let (:starting_position) { 0 }

      expected_moves = {
        "r" => 6,
        "o" => 1,
        "y" => 2,
        "g" => 3,
        "b" => 4,
        "v" => 5
      }

      expected_moves.each do |command, expected_move|
        it "moves #{expected_move} places for #{command}" do
          expect(subject.move(command, starting_position)).to eq(expected_move)
        end
      end
    end
    context "at position 1 rOygbv" do
      let (:starting_position) { 1 }

      expected_moves = {
        "r" => 5,
        "o" => 6,
        "y" => 1,
        "g" => 2,
        "b" => 3,
        "v" => 4
      }

      expected_moves.each do |command, expected_move|
        it "moves #{expected_move} places for #{command}" do
          expect(subject.move(command, starting_position)).to eq(expected_move)
        end
      end
    end

    context "at position 2 roYgbv" do
      let (:starting_position) { 2 }

      expected_moves = {
        "r" => 4,
        "o" => 5,
        "y" => 6,
        "g" => 1,
        "b" => 2,
        "v" => 3
      }

      expected_moves.each do |command, expected_move|
        it "moves #{expected_move} places for #{command}" do
          expect(subject.move(command, starting_position)).to eq(expected_move)
        end
      end
    end
    context "at position 3 royGbv" do
      let (:starting_position) { 3}

      expected_moves = {
        "r" => 3,
        "o" => 4,
        "y" => 5,
        "g" => 6,
        "b" => 1,
        "v" => 2
      }

      expected_moves.each do |command, expected_move|
        it "moves #{expected_move} places for #{command}" do
          expect(subject.move(command, starting_position)).to eq(expected_move)
        end
      end
    end
    context "at position 4 roygBv" do
      let (:starting_position) { 4}

      expected_moves = {
        "r" => 2,
        "o" => 3,
        "y" => 4,
        "g" => 5,
        "b" => 6,
        "v" => 1
      }

      expected_moves.each do |command, expected_move|
        it "moves #{expected_move} places for #{command}" do
          expect(subject.move(command, starting_position)).to eq(expected_move)
        end
      end
    end
    context "at position 5 roygbV" do
      let (:starting_position) { 5}

      expected_moves = {
        "r" => 1,
        "o" => 2,
        "y" => 3,
        "g" => 4,
        "b" => 5,
        "v" => 6
      }

      expected_moves.each do |command, expected_move|
        it "moves #{expected_move} places for #{command}" do
          expect(subject.move(command, starting_position)).to eq(expected_move)
        end
      end
    end
  end

  describe "#distance" do
    it "calculates the distance for a two command program rr as 12" do
      expect(subject.distance("rr")).to eq(12)
    end
    it "calculates 11 for program roygbv" do
      expect(subject.distance("roygbv")).to eq(11)
    end
    it "calculates 11 for program vbgyor" do
      expect(subject.distance("vbgyor")).to eq(30)
    end
    it "calculates 11 for program vvvvvv" do
      expect(subject.distance("vvvvvv")).to eq(35)
    end
  end

  describe "#rearrange_program" do
    it "rearranges the program to the waypoint" do
      expect(subject.optimise_program("rybryb")).to eq("rrbbyy")
    end
  end

  describe "#furthest_available_command" do
    it "works" do
      expect(day2.furthest_available_cmd("roygbv".chars, "r")).to eq("r")
      expect(day2.furthest_available_cmd("oygbv".chars, "r")).to eq("v")
      expect(day2.furthest_available_cmd("oygb".chars, "r")).to eq("b")
      expect(day2.furthest_available_cmd("oyg".chars, "r")).to eq("g")
      expect(day2.furthest_available_cmd("oy".chars, "r")).to eq("y")
      expect(day2.furthest_available_cmd("o".chars, "r")).to eq("o")
      expect(day2.furthest_available_cmd("roygbv".chars, "o")).to eq("o")
      expect(day2.furthest_available_cmd("roygbv".chars, "y")).to eq("y")
      expect(day2.furthest_available_cmd("roygbv".chars, "g")).to eq("g")
      expect(day2.furthest_available_cmd("roygbv".chars, "b")).to eq("b")
      expect(day2.furthest_available_cmd("roygbv".chars, "v")).to eq("v")
    end
  end

  describe "#distance_of_optimised_program" do
    it "gets 33 for vrvbvg" do
      expect(day2.distance_of_optimised_program("vrvbvg")).to eq(33)
    end
  end
end