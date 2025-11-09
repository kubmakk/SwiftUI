//
//  PostData.swift
//  homeworkSwiftUI
//
//  Created by kubmakk on 7/11/25.
//

import SwiftUI

let postsData: [Post] = [
    Post(
        id: "optionals",
        title: "Optionals в Swift",
        description: "Optional — это тип, который может содержать значение или nil. Используйте optional binding (if let, guard let) для безопасного извлечения значений. Избегайте принудительного извлечения (!) там, где это возможно, чтобы предотвратить сбои приложения.",
        image: Image(systemName: "questionmark.circle.fill"),
        imageName: "questionmark.circle.fill"
    ),
    Post(
        id: "closures",
        title: "Замыкания (Closures)",
        description: "Замыкания — это самостоятельные блоки функциональности, которые могут быть переданы и использованы в коде. Они захватывают и сохраняют ссылки на переменные и константы из окружающего контекста. Будьте осторожны с циклическими ссылками при использовании [weak self] или [unowned self].",
        image: Image(systemName: "curlybraces"),
        imageName: "curlybraces"
    ),
    Post(
        id: "protocols",
        title: "Протоколы",
        description: "Протоколы определяют шаблон методов, свойств и других требований, которые подходят для конкретной задачи. Они позволяют реализовать полиморфизм и создавать гибкие, расширяемые архитектуры. Swift поддерживает протокольно-ориентированное программирование.",
        image: Image(systemName: "doc.text.fill"),
        imageName: "doc.text.fill"
    ),
    Post(
        id: "errorhandling",
        title: "Обработка ошибок",
        description: "Swift предоставляет мощную систему обработки ошибок с использованием throw, try, catch. Используйте enum с Error протоколом для определения пользовательских ошибок. Это делает код более надежным и предсказуемым.",
        image: Image(systemName: "exclamationmark.triangle.fill"),
        imageName: "exclamationmark.triangle.fill"
    ),
    Post(
        id: "generics",
        title: "Generics",
        description: "Обобщенный код (Generics) позволяет писать гибкие, повторно используемые функции и типы, которые могут работать с любым типом. Это одна из самых мощных функций Swift, используемая во многих стандартных типах, таких как Array и Dictionary.",
        image: Image(systemName: "chevron.left.forwardslash.chevron.right"),
        imageName: "chevron.left.forwardslash.chevron.right"
    ),
    Post(
        id: "propertywrappers",
        title: "Property Wrappers",
        description: "Property wrappers добавляют слой разделения между кодом, который управляет хранением свойства, и кодом, который определяет свойство. В SwiftUI широко используются @State, @Binding, @ObservedObject и другие property wrappers для управления состоянием.",
        image: Image(systemName: "at.circle.fill"),
        imageName: "at.circle.fill"
    ),
    Post(
        id: "asyncawait",
        title: "Async/Await",
        description: "Современный способ работы с асинхронным кодом в Swift. Async/await делает асинхронный код более читаемым и простым в понимании, избавляя от callback hell. Используйте Task для запуска асинхронных операций.",
        image: Image(systemName: "clock.arrow.circlepath"),
        imageName: "clock.arrow.circlepath"
    ),
    Post(
        id: "valuetypes",
        title: "Value Types vs Reference Types",
        description: "Struct и enum являются типами значений (value types), а class — ссылочным типом (reference type). Типы значений копируются при присваивании, а ссылочные типы передают ссылку. Понимание этого различия критично для эффективной работы со Swift.",
        image: Image(systemName: "arrow.left.arrow.right.circle.fill"),
        imageName: "arrow.left.arrow.right.circle.fill"
    )
]

