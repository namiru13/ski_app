allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 外部プラグインのユニットテストタスクを無効化（「different roots」エラー防止）
// 外部プラグインのユニットテストタスクを無効化（「different roots」エラー防止）
subprojects {
    val disableUnitTestTasks = {
        tasks.forEach { task ->
            if (task.name.contains("UnitTest")) {
                task.enabled = false
            }
        }
    }

    if (project.state.executed) {
        disableUnitTestTasks()
    } else {
        afterEvaluate {
            disableUnitTestTasks()
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
