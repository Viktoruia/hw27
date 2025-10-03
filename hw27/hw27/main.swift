//Создайте класс BankAccount с двумя методами: deposit и withdraw.
//Эти методы должны модифицировать баланс счета.
//
//Создайте несколько потоков, представляющих различные банковские
//операции (например, пополнение счета и снятие наличных). Эти
//потоки будут одновременно изменять баланс счета. Гарантируйте,
//что только один поток может изменять баланс в определенный
//момент времени. Проверьте, что ваша реализация обеспечивает
//корректное и безопасное изменение баланса, даже при
//одновременном выполнении нескольких потоков.

import Foundation

var check = 0
let depositCheck = 1000
let withdrawCheck = 500

let lock = NSLock()

func deposit() {
    
    for _ in 1...5 {
        lock.lock()
        
        check += depositCheck
        print("На счет внесли: \(depositCheck). На счету итого: \(check)")
        
        lock.unlock()
    }
}

func withdraw(){
    
    for _ in 1...5 {
        lock.lock()
        
        check -= withdrawCheck
        print("Со счета сняли: \(withdrawCheck). На счету итого: \(check)")
        
        lock .unlock()
    }
}

Thread {
    deposit()
}.start()

Thread {
    withdraw()
}.start()

sleep(5)
