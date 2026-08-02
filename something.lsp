(defun emailFormat (string)
  "trim and lowercase"
  (string-downcase (string-trim '(#\Space #\Tab #\Newline #\Return) string))) ;; remove certain chars from both ends then lowercase

(format t "Enter your email: ")
(finish-output)

(let ((answer (read-line)))
  (format t "Your email is: ~A~%" (emailFormat answer)))