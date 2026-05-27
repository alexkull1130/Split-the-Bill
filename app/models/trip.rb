class Trip < ApplicationRecord
  has_many :trip_participants, dependent: :destroy
  has_many :users, through: :trip_participants
  has_many :expenses

  attr_accessor :participant_usernames

  validates :name, presence: true, length: { minimum: 5, maximum: 50 }
  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_date_after_start_date
  validate :participants_must_exist

  after_create :save_participants

  #Methods to figure out how muc h everyone has spent, and how much they owe
  def total_spent
    result = {}
    users.each do |user|
      result[user] = expenses.where(user: user).sum(:amount)
    end
    result
  end

  def total_owed
    total = expenses.sum(:amount)
    costPerPerson = total / users.count
    result = {}
    users.each do |user|
      spent = expenses.where(user: user).sum(:amount)
      result[user] = costPerPerson - spent
    end
    result
  end

  def settlements
    creditors = []
    debtors = []

    total_owed.each do |user, amount|
      rounded = amount.round(2)
      next if rounded.zero?
      if rounded > 0
        debtors   << [user, rounded]
      else
        creditors << [user, rounded.abs]
      end
    end

    creditors.sort_by! { |_, amt| -amt }
    debtors.sort_by!   { |_, amt| -amt }

    transactions = []
    while creditors.any? && debtors.any?
      creditor, owed = creditors.first
      debtor,   owes = debtors.first
      payment = [owed, owes].min.round(2)

      transactions << { from: debtor, to: creditor, amount: payment }

      creditors[0] = [creditor, (owed - payment).round(2)]
      debtors[0]   = [debtor,   (owes - payment).round(2)]
      creditors.shift if creditors.first.last <= 0.01
      debtors.shift   if debtors.first.last   <= 0.01
    end

    transactions
  end

  private

  def end_date_after_start_date
    return unless start_date && end_date
    errors.add(:end_date, "must be after the start date") if end_date < start_date
  end

  def save_participants
    return if participant_usernames.blank?
    participant_usernames.split("\n").map(&:strip).each do |name|
      user = User.find_by(name: name)
      trip_participants.create(user: user) if user
    end
  end

  def participants_must_exist
  return if participant_usernames.blank?
  participant_usernames.split("\n").map(&:strip).reject(&:blank?).each do |name|
    unless User.find_by(name: name)
      errors.add(:participant_usernames, "#{name} does not exist")
    end
  end
end
   
end
