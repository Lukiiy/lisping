(format t "What is your name? ")
(finish-output)

(let ((answer (read-line)))
  (format t "You answered: ~A~%" answer))