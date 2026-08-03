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

(defun validPassword-p (string)
  (let ((hasLower nil) (hasUpper nil) (hasDigit nil) (hasSpecial nil))

    (when (< (length string) 6) ;; minimum length
      (return-from validPassword-p nil))
    
    (loop for char across string do
      (when (alpha-char-p char)
        (if (upper-case-p char)
          (setf hasUpper t)
          (setf hasLower t)))
      (when (digit-char-p char)
        (setf hasDigit t))
      
      (when (and (graphic-char-p char) (not (alpha-char-p char)) (not (digit-char-p char)))
        (setf hasSpecial t)))
      
    (and hasLower hasUpper hasDigit hasSpecial)))

(format t "Enter a password: ")
(finish-output)

(let ((pass (read-line)))
  (if (validPassword-p pass)
    (format t "Your password has been set!! ~%")
    (format t "Invalid password! It needs: ~%. At least 8 characters ~%. 1 Lowercase letter ~%. 1 Uppercase letter. ~%. 1 Digit~%. 1 Special character")))