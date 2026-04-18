import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var historyTextView: UITextView!

    var counter: Int = 0

    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        updateLabel()

        historyTextView.isEditable = false
        historyTextView.text = "История изменений:\n"
    }

    func updateLabel() {
        counterLabel.text = "Значение счётчика: \(counter)"
    }

    func currentDateString() -> String {
        return dateFormatter.string(from: Date())
    }

    func addHistory(_ text: String) {
        historyTextView.text += "\(currentDateString()): \(text)\n"

        let range = NSRange(location: historyTextView.text.count - 1, length: 0)
        historyTextView.scrollRangeToVisible(range)
    }

    @IBAction func plusButtonTapped(_ sender: UIButton) {
        counter += 1
        updateLabel()
        addHistory("значение изменено на +1")
    }

    @IBAction func minusButtonTapped(_ sender: UIButton) {
        if counter > 0 {
            counter -= 1
            updateLabel()
            addHistory("значение изменено на -1")
        } else {
            addHistory("попытка уменьшить значение счётчика ниже 0")
        }
    }

    @IBAction func resetButtonTapped(_ sender: UIButton) {
        counter = 0
        updateLabel()
        addHistory("значение сброшено")
    }
}
