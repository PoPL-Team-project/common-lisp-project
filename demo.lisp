;;;; Student Course Analyzer demo
;;;; Uses get-student-courses, student-average and common-courses.
;;;; All grades are between 0 and 100.

(load "3musketeers_project3.lisp")

;; Each student: (id (course grade) (course grade) ...)
(defparameter *students*
  '((101 (cs101 90) (ma201 80) (en105 100))
    (102 (cs101 70) (ph100 91))
    (103 (ma201 85) (cs101 95) (ph100 76))
    (104 (bi110 0) (en105 64))))

(format t "~&===== Student Course Analyzer Demo =====~%")

(format t "~%--- Courses per student (get-student-courses) ---~%")
(format t "Student 101: ~S~%" (get-student-courses *students* 101))
(format t "Student 102: ~S~%" (get-student-courses *students* 102))
(format t "Student 103: ~S~%" (get-student-courses *students* 103))
(format t "Student 104: ~S~%" (get-student-courses *students* 104))

(format t "~%--- Average grade (student-average) ---~%")
(format t "Student 101: ~,2F~%" (student-average *students* 101))
(format t "Student 102: ~,2F~%" (student-average *students* 102))
(format t "Student 103: ~,2F~%" (student-average *students* 103))
(format t "Student 104: ~,2F~%" (student-average *students* 104))

(format t "~%--- Shared courses (common-courses) ---~%")
(format t "101 and 102: ~S~%" (common-courses *students* 101 102))
(format t "101 and 103: ~S~%" (common-courses *students* 101 103))
(format t "102 and 103: ~S~%" (common-courses *students* 102 103))
(format t "102 and 104: ~S~%" (common-courses *students* 102 104))
