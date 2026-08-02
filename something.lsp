(defun emailFormat (string)
  "trim and lowercase"
  (string-downcase (string-trim '(#\Space #\Tab #\Newline #\Return) string))) ;; remove certain chars from both ends then lowercase

(defun validateEmail-p (string) ;; predicate
  (let ((at (position #\@ string)))
    (and at
      (> at 0)
      (position #\. string :start (1+ at)))))

(format t "Enter your email: ")
(finish-output)

(let* ((answer (read-line))
    (email (emailFormat answer)))
  (if (validateEmail-p email)
    (format t "Your email is: ~A~%" email)
    (format t "Invalid email.~%")))