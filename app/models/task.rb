class Task < ApplicationRecord
  validates :title, presence: true, length: { minimum: 3 }, uniqueness: true
  validate :deadline_cannot_be_in_the_past

  def deadline_soon?
    deadline.present? && deadline >= Date.today && deadline <= Date.today + 3.days
  end

  private

  def deadline_cannot_be_in_the_past
    if deadline.present? && deadline < Date.today
      errors.add(:deadline, "tidak boleh tanggal yang sudah lewat")
    end
  end
end