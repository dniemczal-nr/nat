package groovyFiles

pipeline {
    agent any
    stages {
        stage('Check day of a week for a build and launch proper package') {
            steps {
                script {
                    def calendar = new GregorianCalendar()
                    def dayOfWeek = calendar.get(Calendar.DAY_OF_WEEK)

                    switch (dayOfWeek) {
                        case Calendar.MONDAY:
                            parallel (
                                    'AML Package': {
                                        build '01_RunAmlPackage'
                                    },

                                    'BAU Package': {
                                        build 'SleeepJob'
                                        build '02_RunBauPackage'
                                    }
                            )
                            break
                        case Calendar.TUESDAY:
                            build '03_RunCddPackage'
                            break
                        case Calendar.WEDNESDAY:
                            build '04_RunWlmPackage'
                            break
                        case Calendar.THURSDAY:
                            build '05_RunCommonPackage'
                            break
                        case Calendar.FRIDAY:
                            build '06_RunScreenPackage'
                            break
                        default:
                            echo "There is no action for this day of week"
                    }
                }
            }
        }
    }
}